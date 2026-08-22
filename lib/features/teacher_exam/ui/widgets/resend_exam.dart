import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/inner_app_bar.dart';
import 'package:el_moasser_app/core/theming/widgets/input_text.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/helpers/time_helper.dart';

import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/loader.dart';
import '../../../../core/theming/widgets/bottom_sheet_multi_select_list.dart';
import '../../../../core/theming/widgets/multi_select_chips_button.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/x_button.dart';
import '../../../teacher_courses/data/models/teacher_courses.dart';
import '../../../teacher_courses/logic/teacher_courses_main_cubit.dart';
import '../../../teacher_courses/logic/teacher_courses_main_state.dart';
import '../../data/model/exams_response.dart';
import '../../logic/exams_list/exams_cubit.dart';
import '../../logic/exams_list/exams_state.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class ResendExam extends StatefulWidget {
  final ExamModel exam;

  const ResendExam({super.key, required this.exam});

  @override
  State<ResendExam> createState() => _ResendExamState();
}

class _ResendExamState extends State<ResendExam> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _daysController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.exam.name ?? "";
    _descriptionController.text = widget.exam.description ?? "";
    _daysController.text = widget.exam.numberOfDays?.toString() ?? "";

    final coursesCubit = context.read<TeacherCoursesMainCubit>();
    coursesCubit.selectedCourses.clear();
    coursesCubit.getTeacherCourses(isArchived: false).then((_) {
      if (!mounted) return;
      _autoSelectExamCourse();
    });

    // Load the full quiz definition for read-only fields.
    if (widget.exam.id != null) {
      context.read<ExamsCubit>().getExamDetails(widget.exam.id!);
    }
  }

  /// Pre-select the course that matches the exam's courseName so the
  /// target-courses field is filled on init.
  void _autoSelectExamCourse() {
    final cubit = context.read<TeacherCoursesMainCubit>();
    final examCourseName = widget.exam.courseName?.trim();
    if (examCourseName == null || examCourseName.isEmpty) return;
    if (cubit.selectedCourses.isNotEmpty) return;

    final matches = (cubit.currentCourseList ?? []).where(
      (c) => (c.name ?? '').trim() == examCourseName,
    ).toList();
    if (matches.isNotEmpty) {
      cubit.onCoursesConfirmed(matches);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _daysController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ExamsCubit, ExamsStates>(
      // Only react to error states here; createSuccess is handled by the
      // _ResendBottomSheet which already pops both the sheet and this screen.
      listener: (context, state) {
        state.maybeWhen(
          error: (message) {
            context.showErrorToast(message);
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        final isLoading = state is LoadingExams;

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: InnerAppBar(
            backBt: true,
            backGroundColor: whiteColor,
            title: "resend".tr(),
            actions: [
              _buildStatusBadge(widget.exam.computedStatus),
              SizedBox(width: edge),
            ],
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: edge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SubTitleText(text: "enter_exam_information".tr()),
                SizedBox(width: width.w, height: edge),
                InputText(
                  title: "exam_name".tr(),
                  hint: "exam_name_hint".tr(),
                  controller: _nameController,
                  isReadOnly: true,
                ),
                SizedBox(height: edge * 0.75),
                InputText(
                  title: "description".tr(),
                  hint: "exam_description_hint".tr(),
                  controller: _descriptionController,
                  maxLine: 6,
                  isReadOnly: true,
                ),
                SizedBox(height: edge),
                _buildSubjectField(),
                SizedBox(height: edge),
                _buildTargetCoursesField(),
                SizedBox(height: edge),
                _buildExamScopeField(),
                SizedBox(height: edge),
                _buildQuestionOrderField(),
                SizedBox(height: edge),
                _buildExamQuestionsField(),
                SizedBox(height: edge),
                InputText(
                  title: "time_period".tr(),
                  hint: "enter_number_of_days".tr(),
                  controller: _daysController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  suffixIcon: SizedBox(
                    width: 40,
                    child: Center(child: SubTitleText(text: "days".tr())),
                  ),
                ),
                SizedBox(height: edge * 2),
              ],
            ),
          ),
          bottomNavigationBar: SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: edge,
                vertical: edge * 0.5,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GoButton(
                      fun: _onSendTap,
                      titleKey: "send".tr(),
                      loading: isLoading,
                      enable: !isLoading,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ─────────────── Read-only fields (matching EditExam "sent" layout) ───────────────

  Widget _buildSubjectField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleText(
          text: 'subject'.tr(),
          fontSize: 14,
          color: blue800,
          align: TextAlign.start,
        ),
        SizedBox(height: edge / 4),
        Container(
          height: 50,
          padding: EdgeInsets.symmetric(horizontal: edge),
          decoration: BoxDecoration(
            color: blue100,
            borderRadius: BorderRadius.circular(radiusInput),
          ),
          child: Row(
            children: [
              Expanded(
                // Rebuild when the teacher course list finishes loading so the
                // by-name lookup can resolve "subject . grade . term".
                child: BlocBuilder<TeacherCoursesMainCubit, TeacherCoursesMainState>(
                  builder: (context, _) => SubTitleText(
                    text: _subjectText(),
                    align: TextAlign.start,
                    fontSize: 14,
                    textOverflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              Transform.rotate(
                angle: !(context.locale.languageCode == "ar") ? 3.14 : 0,
                child: SvgPicture.asset(Assets.svgsArrowLeft),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTargetCoursesField() {
    return BlocBuilder<TeacherCoursesMainCubit, TeacherCoursesMainState>(
      builder: (context, _) {
        final cubit = context.read<TeacherCoursesMainCubit>();
        final examSub = widget.exam.subjectName?.trim();
        var filteredCourses = (cubit.currentCourseList ?? []).where((c) {
          final sName = c.subject?.name ?? c.subjectName;
          return sName?.trim() == examSub || examSub == null || examSub.isEmpty;
        }).toList();

        if (filteredCourses.isEmpty) {
          filteredCourses = cubit.currentCourseList ?? [];
        }

        return MultiSelectChipsButton(
          selectedItems: cubit.selectedCourses,
          hint: "select_target_courses".tr(),
          title: "target_courses".tr(),
          onRemove: cubit.onCourseRemoved,
          sheetBuilder: (sheetContext) {
            return BlocBuilder<
              TeacherCoursesMainCubit,
              TeacherCoursesMainState
            >(
              bloc: cubit,
              builder: (context, sheetState) {
                // Compute the filtered courses inside the inner builder so
                // the list updates when the courses API response arrives
                // (avoids stale closure capture from the outer builder).
                var sheetFilteredCourses = (cubit.currentCourseList ?? []).where((c) {
                  final sName = c.subject?.name ?? c.subjectName;
                  return sName?.trim() == examSub || examSub == null || examSub.isEmpty;
                }).toList();

                if (sheetFilteredCourses.isEmpty) {
                  sheetFilteredCourses = cubit.currentCourseList ?? [];
                }

                return BottomSheetMultiSelectList(
                  selectedValues: cubit.selectedCourses,
                  list: sheetFilteredCourses,
                  loading: sheetState is LoadingTeacherCourse,
                  titleHint: "select_target_courses".tr(),
                  onConfirm: cubit.onCoursesConfirmed,
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildExamScopeField() {
    return _readOnlyField(
      title: 'exam_scope'.tr(),
      value: "",
      placeholder: "select_exam_scope".tr(),
    );
  }

  Widget _buildQuestionOrderField() {
    final details = context.read<ExamsCubit>().examDetails;
    final orderLabel =
        (details?.isRandomize == true
                ? "random_order_per_student"
                : "custom_order")
            .tr();
    return _readOnlyField(title: "question_order".tr(), value: orderLabel);
  }

  Widget _buildExamQuestionsField() {
    final details = context.read<ExamsCubit>().examDetails;
    final count = details?.questionCount ?? (details?.questions?.length ?? 0);
    final duration =
        details?.totalDuration ??
        (details?.questions?.fold<int>(
              0,
              (sum, q) => sum + (q.question?.duration ?? 0),
            ) ??
            0);
    return _readOnlyField(
      title: 'exam_questions'.tr(),
      value: 'selected_questions_and_duration'.tr(
        args: ['$count', TimeHelper.formatDuration(duration, context)],
      ),
    );
  }

  Widget _readOnlyField({
    required String title,
    required String value,
    String? placeholder,
  }) {
    final hasValue = value.isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleText(
          text: title,
          fontSize: 14,
          color: blue800,
          align: TextAlign.start,
        ),
        SizedBox(height: edge / 4),
        IgnorePointer(
          ignoring: true,
          child: Opacity(
            opacity: 0.6,
            child: Container(
              height: 50,
              width: width.w,
              padding: EdgeInsets.symmetric(horizontal: edge),
              decoration: BoxDecoration(
                color: blue100,
                borderRadius: BorderRadius.circular(radiusInput),
              ),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: SubTitleText(
                  text: hasValue ? value : (placeholder ?? ""),
                  align: TextAlign.start,
                  fontSize: 14,
                  color: hasValue ? blue800 : blue400,
                  textOverflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _subjectText() {
    // Opened from the global quizzes screen: no course object is available and
    // the quiz payload omits subject/grade/term, so look the course up by name
    // from the loaded teacher course list and format it just like AddExam.
    final matched = _matchExamCourse();
    if (matched != null) {
      final text = _formatCourseSubject(matched);
      if (text.isNotEmpty) return text;
    }
    // Fallback: use data from the exam details response (if loaded).
    final details = context.read<ExamsCubit>().examDetails;
    if (details != null) {
      final parts = [
        details.subjectName,
        details.gradeName,
        details.termName,
      ].where((e) => e != null && e.isNotEmpty).toList();
      if (parts.isNotEmpty) return parts.join(" . ");
      if (details.courseName != null && details.courseName!.isNotEmpty) {
        return details.courseName!;
      }
    }
    // Fallback: use data directly from the exam model.
    final parts = [
      widget.exam.subjectName,
      widget.exam.gradeName,
      widget.exam.termName,
    ].where((e) => e != null && e.isNotEmpty).toList();
    if (parts.isNotEmpty) return parts.join(" . ");
    return widget.exam.courseName ?? '';
  }

  /// Formats a course as "subject . grade . term", exactly like AddExam.
  String _formatCourseSubject(TeacherCoursesModel course) {
    final parts = [
      course.subjectName ?? course.subject?.name,
      course.subject?.gradeName,
      course.subject?.term?.name?.getNameByContext(context),
    ].where((e) => e != null && e.trim().isNotEmpty).toList();
    return parts.join(" . ");
  }

  /// Finds the course this exam belongs to in the loaded teacher course list,
  /// matching by course name — the only shared key the quiz payload carries.
  TeacherCoursesModel? _matchExamCourse() {
    final name = (widget.exam.courseName ??
            context.read<ExamsCubit>().examDetails?.courseName)
        ?.trim();
    if (name == null || name.isEmpty) return null;
    for (final c
        in context.read<TeacherCoursesMainCubit>().currentCourseList ?? const []) {
      if ((c.name ?? '').trim() == name) return c;
    }
    return null;
  }

  // ─────────────── Status badge (matching EditExam) ───────────────

  Widget _buildStatusBadge(String state) {
    if (state == "sent") {
      return GoButton(
        fun: () {},
        titleKey: 'sent'.tr(),
        w: 90,
        hi: 25,
        fontSize: 12,
        fontWeight: FontWeight.w400,
        btColor: mainBlueColor,
        textColor: whiteColor,
        icon: Icon(Icons.check, color: whiteColor, size: 16),
      );
    } else if (state == "scheduled" || state == "upcoming") {
      return GoButton(
        fun: () {},
        enable: false,
        titleKey: 'scheduled'.tr(),
        w: 90,
        hi: 25,
        fontSize: 12,
        fontWeight: FontWeight.w400,
        btColor: mainOrangeColor,
        disableColor: mainOrangeColor,
        textColor: whiteColor,
        icon: SvgPicture.asset(
          Assets.svgsProgressEnd,
          colorFilter: ColorFilter.mode(whiteColor, BlendMode.srcIn),
          width: 12,
          height: 12,
        ),
      );
    } else {
      return GoButton(
        fun: () {},
        enable: false,
        titleKey: 'ready_to_send'.tr(),
        w: 90,
        hi: 25,
        fontSize: 12,
        fontWeight: FontWeight.w400,
        btColor: blue100,
        disableColor: blue100,
        textColor: blue400,
      );
    }
  }

  // ─────────────── Submit ───────────────

  void _onSendTap() {
    final selectedCourses = context
        .read<TeacherCoursesMainCubit>()
        .selectedCourses;
    if (selectedCourses.isEmpty) {
      context.showErrorToast("choose_courses".tr());
      return;
    }

    final int numberOfDays = int.tryParse(_daysController.text) ?? 0;
    if (numberOfDays <= 0) {
      context.showErrorToast("enter_number_of_days".tr());
      return;
    }

    final courseIds = selectedCourses.map((c) => c.id!).toList();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => BlocProvider.value(
        value: context.read<ExamsCubit>(),
        child: _ResendBottomSheet(
          examId: widget.exam.id!,
          courseIds: courseIds,
          numberOfDays: numberOfDays,
        ),
      ),
    );
  }
}

// ─────────────── Resend Bottom Sheet ───────────────

class _ResendBottomSheet extends StatefulWidget {
  final String examId;
  final List<String> courseIds;
  final int numberOfDays;

  const _ResendBottomSheet({
    required this.examId,
    required this.courseIds,
    required this.numberOfDays,
  });

  @override
  State<_ResendBottomSheet> createState() => _ResendBottomSheetState();
}

class _ResendBottomSheetState extends State<_ResendBottomSheet> {
  final TextEditingController _startDateController = TextEditingController();
  DateTime? _selectedStartDate;
  bool? _lastIsNow;

  @override
  void dispose() {
    _startDateController.dispose();
    super.dispose();
  }

  void _submit({required bool isNow}) {
    if (!isNow && _selectedStartDate == null) {
      context.showErrorToast("choose_date".tr());
      return;
    }

    final DateTime startDate = isNow
        ? DateTime.now().add(const Duration(seconds: 2))
        : _selectedStartDate!;

    setState(() => _lastIsNow = isNow);

    context.read<ExamsCubit>().resendQuiz(
      quizId: widget.examId,
      body: {
        'courseIds': widget.courseIds,
        'startDate': startDate.toIso8601String(),
        'numberOfDays': widget.numberOfDays,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ExamsCubit, ExamsStates>(
      listener: (context, state) {
        state.maybeWhen(
          createSuccess: () {
            // Close the bottom sheet and pass true back to close the resend screen
            final nav = Navigator.of(context);
            nav.pop();
            nav.pop(true);
          },
          error: (message) {
            context.showErrorToast(message);
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        final isLoading = state is LoadingExams;

        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(radius * 1.5),
              topRight: Radius.circular(radius * 1.5),
            ),
            child: Container(
              padding: EdgeInsets.all(edge),
              color: whiteColor,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  XButton(onTap: () => context.pop()),
                  SizedBox(height: edge * 0.6),
                  TitleText(
                    text: "send_exam".tr(),
                    fontSize: 18,
                    color: blue800,
                  ),
                  SizedBox(height: edge * 0.4),

                  // ─── Send Now ───
                  PressScale(
                    onTap: () {
                      if (!isLoading) _submit(isNow: true);
                    },
                    child: Container(
                      width: width.w,
                      padding: EdgeInsets.all(edge * 0.8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(radiusInput),
                        color: blue50,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TitleText(
                                  text: "send_exam_now".tr(),
                                  fontSize: 16,
                                  color: blue900,
                                ),
                                SizedBox(height: edge * 0.25),
                                SubTitleText(
                                  text: "send_exam_now_hint".tr(),
                                  fontSize: 14,
                                  color: blue800,
                                  align: TextAlign.start,
                                ),
                              ],
                            ),
                          ),
                          if (isLoading && _lastIsNow == true)
                            Loader(color: mainBlueColor),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: edge * 0.4),

                  // ─── Schedule ───
                  Container(
                    padding: EdgeInsets.all(edge * 0.8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(radiusInput),
                      color: blue50,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TitleText(
                          text: "schedule_exam".tr(),
                          fontSize: 16,
                          color: blue900,
                        ),
                        SizedBox(height: edge * 0.25),
                        SubTitleText(
                          text: "schedule_exam_hint".tr(),
                          fontSize: 14,
                          color: blue800,
                          align: TextAlign.start,
                        ),
                        SizedBox(height: edge),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: InputText(
                                hint: "choose_date".tr(),
                                controller: _startDateController,
                                isReadOnly: true,
                                onTap: () async {
                                  final date = await showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now().add(
                                      const Duration(days: 1),
                                    ),
                                    firstDate: DateTime.now().add(
                                      const Duration(days: 1),
                                    ),
                                    lastDate: DateTime.now().add(
                                      const Duration(days: 365),
                                    ),
                                  );
                                  if (date != null) {
                                    _selectedStartDate = date;
                                    _startDateController.text = DateFormat(
                                      'yyyy-MM-dd',
                                    ).format(date);
                                    setState(() {});
                                  }
                                },
                                suffixIcon: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: SvgPicture.asset(
                                    Assets.svgsDate,
                                    colorFilter: ColorFilter.mode(
                                      blue500,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: edge * 0.5),
                            PressScale(
                              onTap: () {
                                if (!isLoading) _submit(isNow: false);
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                    radiusInput,
                                  ),
                                  color: mainBlueColor,
                                ),
                                child: Center(
                                  child: isLoading && _lastIsNow == false
                                      ? Loader(color: Colors.white)
                                      : SvgPicture.asset(
                                          Assets.svgsSendMessage,
                                          colorFilter: ColorFilter.mode(
                                            whiteColor,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: edge * 1.2),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
