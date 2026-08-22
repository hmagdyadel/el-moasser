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
import '../../../../grades/logic/grades_cubit.dart';
import '../../../../grades/logic/grades_states.dart';
import '../../../../../core/constants/app_enums.dart';
import '../../../../library/data/models/library_response.dart';
import '../../../../library/ui/widgets/choose_grade_bottom_sheet.dart';
import '../../../../subjects/data/model/subject_list_response.dart';
import '../../logic/los_library_cubit.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class LosLibraryFilterBottomSheet extends StatefulWidget {
  const LosLibraryFilterBottomSheet({super.key});

  @override
  State<LosLibraryFilterBottomSheet> createState() => _LosLibraryFilterBottomSheetState();
}

class _LosLibraryFilterBottomSheetState extends State<LosLibraryFilterBottomSheet> {
  int? _selectedTermKey;
  SubjectModel? _selectedSubject;
  String? _selectedGradeId;
  String? _selectedTeacherTermId;

  @override
  void initState() {
    super.initState();
    _selectedTermKey = context.read<SubjectCubit>().selectedTerm;
    _selectedGradeId = context.read<LosLibraryCubit>().currentGradeId;
    _selectedTeacherTermId = context.read<LosLibraryCubit>().currentTermId;

    final currentSubjectId = context.read<LosLibraryCubit>().currentSubjectId;
    if (currentSubjectId != null) {
      final subjectList = context.read<SubjectCubit>().subjectList ?? [];
      try {
        _selectedSubject = subjectList.firstWhere((s) => s.id == currentSubjectId);
      } catch (_) {}
    }

    final isTeacher = UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.teacher.name;
    if (isTeacher) {

      if (_selectedGradeId != null) {
        context.read<GradesCubit>().getTermsForGrade(_selectedGradeId!);
      }
    }
  }

  void _onApply() {
    final subjectCubit = context.read<SubjectCubit>();
    String? termId;
    String? subjectId = _selectedSubject?.id;
    String? gradeId;

    final isTeacher = UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.teacher.name;
    if (isTeacher) {
      gradeId = _selectedGradeId;
      final termsList = context.read<GradesCubit>().termsList;
      termId = _selectedTeacherTermId ?? (termsList.isNotEmpty ? termsList.first.id : null);
    } else {
      gradeId = UserUtilities().userDataForActiveAccount?.gradeId;
      if (_selectedSubject != null) {
        termId = _selectedSubject?.term?.id;
      } else if (subjectCubit.subjectList?.isNotEmpty ?? false) {
        termId = subjectCubit.subjectList!.first.term?.id;
      }
    }

    context.read<LosLibraryCubit>().fetchLearningObjects(
      termId: termId,
      subjectId: subjectId,
      gradeId: gradeId,
    );

    Navigator.pop(context);
  }

  String _getTermText(int termKey, List<String> terms) {
    if (termKey > 0 && termKey <= terms.length) {
      return terms[termKey - 1];
    }
    return terms.isNotEmpty ? terms[0].tr() : "first_term".tr();
  }

  void _onReset() {
    final isTeacher = UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.teacher.name;
    setState(() {
      _selectedTermKey = context.read<SubjectCubit>().selectedTerm;
      _selectedSubject = null;
      if (isTeacher) {
        _selectedGradeId = null;
        _selectedTeacherTermId = null;
      }
    });

    // Clear the filter
    context.read<LosLibraryCubit>().fetchLearningObjects(
      termId: null,
      subjectId: null,
      gradeId: isTeacher ? null : UserUtilities().userDataForActiveAccount?.gradeId,
    );
    context.pop();
  }

  final isTeacher = UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.teacher.name;

  int get _appliedFiltersCount {
    int count = 0;

    // Term is intentionally not counted: it always carries a default value
    // (the student's context term, or the teacher grade's first term), so
    // counting it would report an applied filter even when the user hasn't
    // chosen anything. Only grade (teachers) and subject are optional filters
    // that start empty.
    if (isTeacher && _selectedGradeId != null) count++;

    if (_selectedSubject != null) count++;
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final content = SizedBox(
      height: 0.5.sh ,
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius * 1.5),
          topRight: Radius.circular(radius * 1.5),
        ),
        child: Container(
          color: whiteColor,
          child: Column(
            children: [
              _buildHeader(),
              SizedBox(height: edge * 0.9),
              _buildFilterRows(context),
              const Spacer(),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );

    // Grade defaults to "all" (no grade pre-selected). The user picks a grade
    // explicitly, which then loads its terms. This keeps the initial state
    // consistent every time the sheet is opened.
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
                TitleText(text: "filter".tr(), color: mainBlueColor, fontSize: 16),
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
    final isTeacher = UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.teacher.name;
    return Column(
      children: [
        if (isTeacher) ...[_buildGradeRow(context), SizedBox(height: edge * 0.4)],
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
            final selectedGrade = gradesList.firstWhere((g) => g.id == _selectedGradeId);
            gradeText = context.locale.languageCode == 'ar'
                ? (selectedGrade.descriptions?.ar ?? selectedGrade.descriptions?.en ?? "all".tr())
                : (selectedGrade.descriptions?.en ?? selectedGrade.descriptions?.ar ?? "all".tr());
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
              return FilterOption(id: g.id ?? '', name: name, value: g.id ?? '');
            }).toList();

            final result = await showModalBottomSheet<String>(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) => ChooseGradeBottomSheet(selectedValue: _selectedGradeId, options: options),
            );

            // Replicate MainFilterBottomSheet's behavior where null implies "all"
            setState(() {
              _selectedGradeId = result;
              _selectedTeacherTermId = null; // Clear term if grade changes
              _selectedSubject = null; // Clear subject if grade changes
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
                text: "filter_applied".tr(args: [_appliedFiltersCount.toString()]),
                color: blue800,
                fontSize: 14,
              ),
              PressScale(
                onTap: _onReset,
                child: IntrinsicWidth(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TitleText(text: "filter_reset".tr(), color: mainBlueColor, fontSize: 14),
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
          final termsList = context.read<GradesCubit>().termsList;

          String termText = "first_term".tr();
          if (termsList.isNotEmpty) {
            final effectiveTermId = _selectedTeacherTermId ?? termsList.first.id;
            try {
              final selectedTerm = termsList.firstWhere((t) => t.id == effectiveTermId);
              termText = context.locale.languageCode == 'ar'
                  ? (selectedTerm.descriptions?.ar ?? selectedTerm.descriptions?.en ?? "first_term".tr())
                  : (selectedTerm.descriptions?.en ?? selectedTerm.descriptions?.ar ?? "first_term".tr());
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
                return FilterOption(id: t.id ?? '', name: name, value: t.id ?? '');
              }).toList();

              final result = await showModalBottomSheet<String>(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) => ChooseGradeBottomSheet(
                  selectedValue: _selectedTeacherTermId ?? termsList.first.id,
                  options: options,
                  showAllOption: false,
                ),
              );

              if (result != null) {
                setState(() {
                  _selectedTeacherTermId = result;
                  _selectedSubject = null; // Clear subject if term changes
                });

                if (_selectedGradeId != null) {
                  subjectCubit.filterSubjects(
                    gradeId: _selectedGradeId,
                    termId: _selectedTeacherTermId,
                  );
                }
              }
            },
            child: FilterRow(label: "term".tr(), value: termText),
          );
        },
      );
    }

    final terms = context.read<NotificationCubit>().terms ?? ["first_term", "second_term"];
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
              borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
            ),
            child: TermsBottomSheet(terms: terms),
          ),
        );

        if (result != null && result != _selectedTermKey) {
          if (!mounted) return;
          setState(() {
            _selectedTermKey = result;
            _selectedSubject = null;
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
        final subjectText = _selectedSubject?.name ?? "all".tr();
        return GestureDetector(
          onTap: () async {
            final subjectList = context.read<SubjectCubit>().subjectList ?? [];
            if (subjectList.isEmpty) return;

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
                child: SubjectBottomSheet(subjectList: subjectList),
              ),
            );

            if (result != null) {
              setState(() {
                _selectedSubject = result;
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

  const SubjectBottomSheet({super.key, required this.subjectList});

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
                  separatorBuilder: (context, index) => SizedBox(height: edge * 0.4),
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
                        child: Row(children: [SubTitleText(text: subject.name ?? "")]),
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
