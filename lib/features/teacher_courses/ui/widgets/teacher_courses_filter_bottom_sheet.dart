import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:el_moasser_app/features/home/ui/student_home/widgets/terms_bottom_sheet.dart';
import 'package:el_moasser_app/features/library/ui/widgets/filter_row_widget.dart';
import 'package:el_moasser_app/features/notifications/logic/notification_cubit.dart';
import 'package:el_moasser_app/features/subjects/logic/subject_cubit.dart';
import 'package:el_moasser_app/features/subjects/logic/subject_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constants/dimensions_constants.dart';
import '../../../../../../core/helpers/user_utilities.dart';
import '../../../../../../core/theming/managers/color_manager.dart';
import '../../../../../../core/theming/widgets/drag_handle.dart';
import '../../../../../../core/theming/widgets/go_button.dart';
import '../../../../../../core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/features/grades/logic/grades_cubit.dart';
import 'package:el_moasser_app/features/grades/logic/grades_states.dart';
import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:el_moasser_app/features/library/data/models/library_response.dart';
import 'package:el_moasser_app/features/library/ui/widgets/choose_grade_bottom_sheet.dart';
import 'package:el_moasser_app/features/subjects/data/model/subject_list_response.dart';
import '../../logic/teacher_courses_main_cubit.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class TeacherCoursesFilterBottomSheet extends StatefulWidget {
  const TeacherCoursesFilterBottomSheet({super.key});

  @override
  State<TeacherCoursesFilterBottomSheet> createState() =>
      _TeacherCoursesFilterBottomSheetState();
}

class _TeacherCoursesFilterBottomSheetState
    extends State<TeacherCoursesFilterBottomSheet> {
  int? _selectedTermKey;
  SubjectModel? _selectedSubject;

  /// The applied subject as the cubit knows it — an id, with no model behind it
  /// until the subject list is loaded and one can be matched.
  ///
  /// Kept alongside [_selectedSubject] because the sheet is rebuilt from
  /// scratch every time it opens, and the id is all that survives. Without it
  /// the row reset to "all" on reopen and the next Apply silently dropped a
  /// filter the teacher had never cleared.
  String? _selectedSubjectId;
  String? _selectedGradeId;
  String? _selectedTeacherTermId;

  /// The subject to show: whatever was picked in this session, else the applied
  /// one looked up in the current list.
  SubjectModel? _resolveSubject(List<SubjectModel> subjects) {
    if (_selectedSubject != null) return _selectedSubject;
    if (_selectedSubjectId == null) return null;
    for (final subject in subjects) {
      if (subject.id == _selectedSubjectId) return subject;
    }
    return null;
  }

  bool get _hasSubjectFilter =>
      _selectedSubject != null || _selectedSubjectId != null;

  /// The subject options with the endpoint's repeats folded away.
  ///
  /// `teacher-subjects/filter` answers with one row per teacher-subject link,
  /// so a subject the teacher covers in more than one course arrives more than
  /// once and the picker listed the same name twice with nothing to tell the
  /// entries apart.
  ///
  /// Keyed on the id, falling back to name and term where a row carries none,
  /// so a missing id cannot reintroduce the duplicate this removes.
  List<SubjectModel> _distinctSubjects(List<SubjectModel> subjects) {
    final seen = <String>{};
    final distinct = <SubjectModel>[];
    for (final subject in subjects) {
      final key = subject.id ?? '${subject.name}|${subject.term?.id}';
      if (seen.add(key)) distinct.add(subject);
    }
    return distinct;
  }

  /// Appends the term when two different subjects share a name, so the rows
  /// that survive deduplication are still distinguishable. A subject really can
  /// exist once per term, and both are valid choices.
  String _subjectLabel(SubjectModel subject, List<SubjectModel> options) {
    final name = subject.name ?? '';
    final isAmbiguous =
        options.where((other) => (other.name ?? '') == name).length > 1;
    if (!isAmbiguous) return name;
    final term = subject.term?.name?.getNameByContext(context);
    return (term == null || term.isEmpty) ? name : '$name • $term';
  }

  void _clearSubject() {
    _selectedSubject = null;
    _selectedSubjectId = null;
  }

  @override
  void initState() {
    super.initState();
    _selectedTermKey = context.read<SubjectCubit>().selectedTerm;
    final coursesCubit = context.read<TeacherCoursesMainCubit>();
    _selectedGradeId = coursesCubit.currentGradeId;
    _selectedTeacherTermId = coursesCubit.currentTermId;
    _selectedSubjectId = coursesCubit.currentSubjectId;

    final isTeacher =
        UserUtilities().userDataForActiveAccount?.userType ==
        UserTypeEnum.teacher.name;
    if (isTeacher) {
      final gradesCubit = context.read<GradesCubit>();

      if (gradesCubit.gradesList.isEmpty) {
        gradesCubit.getTeacherGrades();
      }

      // Only load terms when a grade is actually filtered on. With no grade
      // selected the sheet stays on "all" — don't auto-pick the first grade.
      if (_selectedGradeId != null) {
        gradesCubit.getTermsForGrade(_selectedGradeId!);
      }

      // The subject row hides itself when there are no subjects to choose
      // from, so an applied subject would be both unshown and unchangeable if
      // the list had been dropped since it was picked.
      final subjectCubit = context.read<SubjectCubit>();
      if ((subjectCubit.subjectList?.isEmpty ?? true) &&
          (_selectedGradeId != null || _selectedSubjectId != null)) {
        subjectCubit.filterSubjects(
          gradeId: _selectedGradeId,
          termId: _selectedTeacherTermId,
        );
      }
    }
  }

  void _onApply() {
    final subjectCubit = context.read<SubjectCubit>();
    String? termId;
    String? subjectId = _selectedSubject?.id ?? _selectedSubjectId;
    String? gradeId;

    final isTeacher =
        UserUtilities().userDataForActiveAccount?.userType ==
        UserTypeEnum.teacher.name;
    if (isTeacher) {
      gradeId = _selectedGradeId;
      // Only what the user actually picked — no falling back to a default term.
      termId = _selectedTeacherTermId;
    } else {
      gradeId = UserUtilities().userDataForActiveAccount?.gradeId;
      if (_selectedSubject != null) {
        termId = _selectedSubject?.term?.id;
      } else if (subjectCubit.subjectList?.isNotEmpty ?? false) {
        termId = subjectCubit.subjectList!.first.term?.id;
      }
    }

    final cubit = context.read<TeacherCoursesMainCubit>();
    cubit.currentGradeId = gradeId;
    cubit.currentTermId = termId;
    cubit.currentSubjectId = subjectId;

    cubit.getTeacherCourses();

    Navigator.pop(context);
  }

  String _getTermText(int termKey, List<String> terms) {
    if (termKey > 0 && termKey <= terms.length) {
      return terms[termKey - 1];
    }
    return terms.isNotEmpty ? terms[0].tr() : "first_term".tr();
  }

  void _onReset() {
    final isTeacher =
        UserUtilities().userDataForActiveAccount?.userType ==
        UserTypeEnum.teacher.name;
    setState(() {
      _selectedTermKey = context.read<SubjectCubit>().selectedTerm;
      _clearSubject();
      if (isTeacher) {
        _selectedGradeId = null;
        _selectedTeacherTermId = null;
      }
    });

    // Clear the filter
    final cubit = context.read<TeacherCoursesMainCubit>();
    cubit.currentGradeId = isTeacher
        ? null
        : UserUtilities().userDataForActiveAccount?.gradeId;
    cubit.currentTermId = null;
    cubit.currentSubjectId = null;

    cubit.getTeacherCourses();
    context.pop();
  }

  final isTeacher =
      UserUtilities().userDataForActiveAccount?.userType ==
      UserTypeEnum.teacher.name;

  int get _appliedFiltersCount {
    int count = 0;

    if (isTeacher) {
      if (_selectedGradeId != null) count++;
      if (_selectedTeacherTermId != null) count++;
    } else {
      // We consider it applied if term is explicitly selected
      if (_selectedTermKey != null) count++;
    }

    if (_hasSubjectFilter) count++;
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final content = SizedBox(
      //height: isTeacher ? 0.5.sh : 0.4.sh,
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius * 1.5),
          topRight: Radius.circular(radius * 1.5),
        ),
        child: Container(
          color: whiteColor,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: .min,
              children: [
                _buildHeader(),
                SizedBox(height: edge * 0.9),
                _buildFilterRows(context),

                _buildFooter(),
              ],
            ),
          ),
        ),
      ),
    );

    return content;
  }

  Widget _buildHeader() {
    return Container(
      height: 80.h,
      decoration: BoxDecoration(
        color: secBlueColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius * 1.5),
          topRight: Radius.circular(radius * 1.5),
        ),
      ),
      padding: EdgeInsets.all(edge),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          XButton(onTap: () => context.pop()),
          SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TitleText(
                  text: "filter".tr(),
                  color: mainBlueColor,
                  fontSize: 16,
                ),
                SizedBox(height: edge * 0.2),
                Expanded(
                  child: SubTitleText(
                    text: "choose_courses_wanted".tr(),
                    color: mainBlueColor,
                    fontSize: 16,
                    align: TextAlign.start,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterRows(BuildContext context) {
    final isTeacher =
        UserUtilities().userDataForActiveAccount?.userType ==
        UserTypeEnum.teacher.name;
    return Column(
      children: [
        if (isTeacher) ...[
          _buildGradeRow(context),
          SizedBox(height: edge * 0.4),
        ],
        _buildTermRow(context),
        // Only show the subject filter when there are subjects to choose from.
        BlocBuilder<SubjectCubit, SubjectStates>(
          builder: (context, state) {
            final subjectList = context.read<SubjectCubit>().subjectList ?? [];
            if (subjectList.isEmpty) return const SizedBox.shrink();
            return Column(
              children: [
                SizedBox(height: edge * 0.4),
                _buildSubjectRow(context),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildGradeRow(BuildContext context) {
    return BlocBuilder<GradesCubit, GradesStates>(
      builder: (context, state) {
        final gradesList = context.read<GradesCubit>().gradesList;

        String gradeText = "all".tr();
        if (_selectedGradeId != null) {
          try {
            final selectedGrade = gradesList.firstWhere(
              (g) => g.id == _selectedGradeId,
            );
            gradeText = context.locale.languageCode == 'ar'
                ? (selectedGrade.descriptions?.ar ??
                      selectedGrade.descriptions?.en ??
                      "all".tr())
                : (selectedGrade.descriptions?.en ??
                      selectedGrade.descriptions?.ar ??
                      "all".tr());
          } catch (_) {}
        }

        return PressScale(
          onTap: () async {
            if (gradesList.isEmpty) return;

            final gradesCubit = context.read<GradesCubit>();
            final subjectCubit = context.read<SubjectCubit>();

            final options = gradesList.map((g) {
              final name = context.locale.languageCode == 'ar'
                  ? (g.descriptions?.ar ?? g.descriptions?.en ?? '')
                  : (g.descriptions?.en ?? g.descriptions?.ar ?? '');
              return FilterOption(
                id: g.id ?? '',
                name: name,
                value: g.id ?? '',
              );
            }).toList();

            final result = await showModalBottomSheet<String>(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) => ChooseGradeBottomSheet(
                selectedValue: _selectedGradeId,
                options: options,
              ),
            );

            // Replicate MainFilterBottomSheet's behavior where null implies "all"
            setState(() {
              _selectedGradeId = result;
              _selectedTeacherTermId = null; // Clear term if grade changes
              _clearSubject(); // Clear subject if grade changes
            });

            if (result != null && result.isNotEmpty) {
              await gradesCubit.getTermsForGrade(result);
              if (gradesCubit.termsList.isNotEmpty && mounted) {
                subjectCubit.filterSubjects(
                  gradeId: result,
                  termId: gradesCubit.termsList.first.id,
                );
              }
            }
          },
          child: FilterRow(label: "grade_".tr(), value: gradeText),
        );
      },
    );
  }

  Widget _buildFooter() {
    return Padding(
      padding: EdgeInsets.all(edge),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SubTitleText(
                text: "filter_applied".tr(
                  args: [_appliedFiltersCount.toString()],
                ),
                color: blue800,
                fontSize: 14,
              ),
              PressScale(
                onTap: _onReset,
                child: IntrinsicWidth(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TitleText(
                        text: "filter_reset".tr(),
                        color: mainBlueColor,
                        fontSize: 14,
                      ),
                      SizedBox(height: edge * 0.1),
                      Container(
                        height: 1.5,
                        color: mainBlueColor.withValues(alpha: 0.7),
                        width: double.infinity,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: edge * 0.5),
          GoButton(fun: _onApply, titleKey: "apply_filter".tr()),
          SizedBox(height: edge * 0.5),
        ],
      ),
    );
  }

  Widget _buildTermRow(BuildContext context) {
    if (isTeacher) {
      return BlocBuilder<GradesCubit, GradesStates>(
        builder: (context, state) {
          // With a grade picked, only that grade's terms are valid — term ids
          // are not shared across grades. With no grade ("all") the endpoint
          // has nothing to answer, so offer the terms the teacher's own
          // courses actually use instead of leaving the row dead.
          final termsList = _selectedGradeId != null
              ? context.read<GradesCubit>().termsList
              : context.read<TeacherCoursesMainCubit>().knownTermsList;

          String termText = "all".tr();
          if (_selectedTeacherTermId != null && termsList.isNotEmpty) {
            try {
              final selectedTerm = termsList.firstWhere(
                (t) => t.id == _selectedTeacherTermId,
              );
              termText = context.locale.languageCode == 'ar'
                  ? (selectedTerm.descriptions?.ar ??
                        selectedTerm.descriptions?.en ??
                        "all".tr())
                  : (selectedTerm.descriptions?.en ??
                        selectedTerm.descriptions?.ar ??
                        "all".tr());
            } catch (_) {}
          }

          return PressScale(
            onTap: () async {
              if (termsList.isEmpty) return;

              final subjectCubit = context.read<SubjectCubit>();

              final options = termsList.map((t) {
                final name = context.locale.languageCode == 'ar'
                    ? (t.descriptions?.ar ?? t.descriptions?.en ?? '')
                    : (t.descriptions?.en ?? t.descriptions?.ar ?? '');
                return FilterOption(
                  id: t.id ?? '',
                  name: name,
                  value: t.id ?? '',
                );
              }).toList();

              final result = await showModalBottomSheet<String>(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) => ChooseGradeBottomSheet(
                  selectedValue: _selectedTeacherTermId,
                  options: options,
                ),
              );

              // Same convention as the grade row: null means "all".
              setState(() {
                _selectedTeacherTermId = result;
                _clearSubject(); // Clear subject if term changes
              });

              if (_selectedGradeId != null) {
                subjectCubit.filterSubjects(
                  gradeId: _selectedGradeId,
                  termId: _selectedTeacherTermId,
                );
              }
            },
            child: FilterRow(label: "term".tr(), value: termText),
          );
        },
      );
    }

    final terms =
        context.read<NotificationCubit>().terms ??
        ["first_term", "second_term"];
    final termText = _getTermText(_selectedTermKey ?? 1, terms);

    return GestureDetector(
      onTap: () async {
        // Capture before the async gap so we don't use `context` after awaiting.
        final subjectCubit = context.read<SubjectCubit>();
        final result = await showModalBottomSheet<int>(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) => Container(
            decoration: const BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            child: TermsBottomSheet(terms: terms),
          ),
        );

        if (result != null && result != _selectedTermKey) {
          if (!mounted) return;
          setState(() {
            _selectedTermKey = result;
            _clearSubject();
          });
          subjectCubit.getHomeSubjectsList(termKey: result);
        }
      },
      child: FilterRow(label: "term".tr(), value: termText),
    );
  }

  Widget _buildSubjectRow(BuildContext context) {
    return BlocBuilder<SubjectCubit, SubjectStates>(
      builder: (context, state) {
        final subjects =
            _distinctSubjects(context.read<SubjectCubit>().subjectList ?? []);
        final selected = _resolveSubject(subjects);
        final subjectText =
            selected == null ? "all".tr() : _subjectLabel(selected, subjects);
        return GestureDetector(
          onTap: () async {
            if (subjects.isEmpty) return;

            final result = await showModalBottomSheet<SubjectModel>(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) => Container(
                decoration: const BoxDecoration(
                  color: whiteColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: SubjectBottomSheet(
                  subjectList: subjects,
                  labelBuilder: (subject) => _subjectLabel(subject, subjects),
                ),
              ),
            );

            if (result != null) {
              setState(() {
                _selectedSubject = result;
                _selectedSubjectId = result.id;
              });
            }
          },
          child: FilterRow(label: "subject".tr(), value: subjectText),
        );
      },
    );
  }
}

class SubjectBottomSheet extends StatelessWidget {
  final List<SubjectModel> subjectList;

  /// How to render a row. Lets the caller disambiguate subjects that share a
  /// name; falls back to the plain name.
  final String Function(SubjectModel)? labelBuilder;

  const SubjectBottomSheet({
    super.key,
    required this.subjectList,
    this.labelBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.4,
      minChildSize: 0.3,
      maxChildSize: 0.7,
      expand: false,
      builder: (context, scrollController) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: edge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: edge * 0.2),
              const DragHandle(),
              SizedBox(height: edge * 0.6),
              TitleText(text: "subject".tr(), color: mainBlueColor),
              SizedBox(height: edge * 0.6),
              Expanded(
                child: ListView.separated(
                  controller: scrollController,
                  itemCount: subjectList.length,
                  separatorBuilder: (context, index) =>
                      SizedBox(height: edge * 0.4),
                  itemBuilder: (context, index) {
                    final subject = subjectList[index];
                    return PressScale(
                      onTap: () {
                        Navigator.pop(context, subject);
                      },
                      child: Container(
                        padding: EdgeInsets.all(edge * 0.8),
                        decoration: BoxDecoration(
                          color: blue50,
                          borderRadius: BorderRadius.circular(radiusInput),
                        ),
                        child: Row(
                          children: [
                            SubTitleText(
                              text: labelBuilder?.call(subject) ??
                                  subject.name ??
                                  "",
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: edge * 0.4),
            ],
          ),
        );
      },
    );
  }
}
