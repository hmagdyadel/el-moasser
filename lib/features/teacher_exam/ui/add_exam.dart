import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../core/helpers/time_helper.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/bottom_sheet_button.dart';
import '../../../core/theming/widgets/bottom_sheet_list.dart';
import '../../../core/theming/widgets/bottom_sheet_multi_select_list.dart';
import '../../../core/theming/widgets/bottom_sheet_multi_select_list_recursive.dart';
import '../../../core/theming/widgets/go_button.dart';
import '../../../core/theming/widgets/inner_app_bar.dart';
import '../../../core/theming/widgets/input_text.dart';
import '../../../core/theming/widgets/multi_select_chips_button.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import '../../subject_tree/logic/subject_tree_cubit.dart';
import '../../subject_tree/logic/subject_tree_states.dart';
import '../../subjects/data/model/subject_list_response.dart';
import '../../subjects/logic/subject_cubit.dart';
// `show` keeps this file's existing `Loading` (subject tree) unambiguous.
import '../../subjects/logic/subject_states.dart' show SubjectStates, SubjectStatesPatterns;
import '../../teacher_courses/data/models/teacher_courses.dart';
import '../../teacher_courses/logic/teacher_courses_main_cubit.dart';
import '../../teacher_courses/logic/teacher_courses_main_state.dart';
import '../../teacher_questions/data/models/teacher_question_model.dart';
import '../data/model/send_exam_args.dart';
import '../logic/add_exam/add_exams_cubit.dart';
import '../logic/add_exam/add_exams_state.dart';
import 'widgets/send_exam_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class AddExam extends StatefulWidget {
  /// [course] is null when the screen is opened from the global exams list,
  /// which has no course in hand — the teacher then picks the subject here,
  /// exactly as [CreateHomework] does for assignments.
  const AddExam({super.key, this.course});

  final TeacherCoursesModel? course;

  @override
  State<AddExam> createState() => _AddExamState();
}

class _AddExamState extends State<AddExam> {
  final TextEditingController examTitleController = TextEditingController();
  final TextEditingController examDescriptionController = TextEditingController();
  final TextEditingController examDurationController = TextEditingController();

  late final teacherCoursesCubit = context.read<TeacherCoursesMainCubit>();
  late final subjectTreeCubit = context.read<SubjectTreeCubit>();
  bool willSent = true;

  /// The subject the exam belongs to. Fixed to [AddExam.course]'s subject when
  /// one was passed in, otherwise chosen by the teacher on this screen.
  SubjectModel? selectedSubject;

  /// Whether the subject was decided by the caller and must stay locked.
  bool get _subjectIsFixed => widget.course != null;

  final ValueNotifier<
    ({List<TeacherQuestionModel> gpsQuestions, List<TeacherQuestionModel> teacherQuestions, int duration})
  >
  selectedQuestionsNotifier = ValueNotifier((gpsQuestions: [], teacherQuestions: [], duration: 0));

  @override
  void initState() {
    super.initState();
    // SubjectTreeCubit is provided once at the app root, so its selection
    // outlives this screen: without clearing it, a second exam opens with the
    // first one's scope already ticked. A new exam always starts with none.
    subjectTreeCubit.selectedTree = [];

    final course = widget.course;
    if (course != null) {
      // Filter courses by the exam's subject — mirrors homework behaviour.
      selectedSubject = course.subject;
      final subjectId = course.subject?.id ?? course.subjectId;
      teacherCoursesCubit.currentSubjectId = subjectId;
      teacherCoursesCubit.selectedCourses = [course];
      teacherCoursesCubit.getTeacherCourses(isArchived: false);
      if (subjectId != null) subjectTreeCubit.getSubjectTree(subjectId);
    } else {
      // Opened from the global exams list. TeacherCoursesMainCubit is likewise
      // app-wide, so the previous exam's courses have to go too before the
      // teacher picks a subject here.
      teacherCoursesCubit.currentSubjectId = null;
      teacherCoursesCubit.selectedCourses = [];
      subjectTreeCubit.subjectTreeResponse = [];
      context.read<SubjectCubit>().filterSubjects();
    }
  }

  void _onSubjectSelected(SubjectModel subject) {
    setState(() => selectedSubject = subject);
    // Courses, scope and questions are all scoped to the subject, so switching
    // it invalidates every downstream choice.
    teacherCoursesCubit.currentSubjectId = subject.id;
    teacherCoursesCubit.selectedCourses = [];
    teacherCoursesCubit.getTeacherCourses(isArchived: false);
    subjectTreeCubit.selectedTree = [];
    selectedQuestionsNotifier.value = (gpsQuestions: [], teacherQuestions: [], duration: 0);
    if (subject.id != null) subjectTreeCubit.getSubjectTree(subject.id!);
  }

  String _formatSubject(BuildContext context, SubjectModel? subject) {
    if (subject == null) return "";
    final parts = [
      subject.name,
      subject.gradeName,
      subject.term?.descriptions?.getNameByContext(context),
    ].where((e) => e != null && e.isNotEmpty).toList();
    return parts.join(" • ");
  }

  /// Subject selector shown only when no course was passed in. Mirrors the one
  /// in [CreateHomework], down to auto-selecting a lone subject.
  Widget _buildSubjectPicker() {
    return BlocConsumer<SubjectCubit, SubjectStates>(
      listener: (context, state) {
        final subjects = context.read<SubjectCubit>().subjectList ?? [];
        if (subjects.length == 1 && selectedSubject == null) {
          _onSubjectSelected(subjects.first);
        }
      },
      builder: (context, state) {
        final subjectCubit = context.read<SubjectCubit>();
        final subjects = subjectCubit.subjectList ?? [];
        final bool disableSubject = subjects.length == 1;

        return IgnorePointer(
          ignoring: disableSubject,
          child: Opacity(
            opacity: disableSubject ? 0.6 : 1.0,
            child: BottomSheetButton(
              backgroundColor: disableSubject ? blue100 : null,
              valueText: selectedSubject == null ? null : _formatSubject(context, selectedSubject),
              hint: "subject_hint".tr(),
              canOpen: !disableSubject,
              sheetBuilder: (sheetContext) {
                return BlocProvider.value(
                  value: subjectCubit,
                  child: BlocBuilder<SubjectCubit, SubjectStates>(
                    builder: (builderContext, innerState) {
                      return BottomSheetList(
                        value: selectedSubject,
                        list: subjects,
                        itemTextBuilder: (context, item) => _formatSubject(context, item as SubjectModel),
                        onChange: (v) {
                          _onSubjectSelected(v as SubjectModel);
                          Navigator.pop(context);
                        },
                        loading: innerState.maybeWhen(loading: () => true, orElse: () => false),
                        titleHint: "subjects".tr(),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    selectedQuestionsNotifier.dispose();
    examTitleController.dispose();
    examDescriptionController.dispose();
    examDurationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final addExamCubit = context.read<AddExamCubit>();

    return Scaffold(
      appBar: InnerAppBar(
        backGroundColor: whiteColor,
        x: false,
        backBt: true,
        title: "create_exam".tr(),
        actions: [
          Container(
            padding: EdgeInsets.symmetric(vertical: edge * 0.15, horizontal: edge * 0.4),
            decoration: BoxDecoration(color: blue100, borderRadius: BorderRadius.circular(radiusInput * 2.2)),
            child: SubTitleText(text: "ready_to_send".tr(), fontSize: 12, color: blue400),
          ),
          SizedBox(width: edge),
        ],
      ),
      body: SingleChildScrollView(
        padding: .all(edge),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            SubTitleText(text: "enter_exam_information".tr()),
            SizedBox(width: width.w, height: edge),
            InputText(title: 'exam_name'.tr(), hint: "exam_name_hint".tr(), controller: examTitleController),
            SizedBox(height: edge),
            InputText(
              title: 'description'.tr(),
              hint: "exam_description_hint".tr(),
              maxLine: 5,
              controller: examDescriptionController,
            ),
            SizedBox(height: edge),
            TitleText(text: 'subject'.tr(), fontSize: 14, color: blue800, align: TextAlign.start),
            SizedBox(height: edge / 4),
            if (_subjectIsFixed)
              Container(
                height: 50,
                padding: .symmetric(horizontal: edge),
                decoration: BoxDecoration(color: blue100, borderRadius: .circular(radiusInput)),
                child: Row(
                  children: [
                    Expanded(
                      child: SubTitleText(
                        text:
                            "${widget.course!.subjectName} . ${widget.course!.subject?.gradeName} . ${widget.course!.subject?.term?.name?.getNameByContext(context)}",
                        align: .start,
                        fontSize: 14,
                        textOverflow: .ellipsis,
                      ),
                    ),

                    Transform.rotate(
                      angle: !(context.locale.languageCode == "ar") ? 3.14 : 0,
                      child: SvgPicture.asset(Assets.svgsArrowLeft),
                    ),
                  ],
                ),
              )
            else
              _buildSubjectPicker(),
            SizedBox(height: edge),
            BlocBuilder<TeacherCoursesMainCubit, TeacherCoursesMainState>(
              builder: (builderContext, teacherState) {
                return MultiSelectChipsButton(
                  selectedItems: teacherCoursesCubit.selectedCourses,
                  hint: "select_target_courses".tr(),
                  title: "target_courses".tr(),
                  onRemove: teacherCoursesCubit.onCourseRemoved,
                  sheetBuilder: (sheetContext) {
                    return BlocBuilder<TeacherCoursesMainCubit, TeacherCoursesMainState>(
                      bloc: teacherCoursesCubit,
                      builder: (context, sheetTeacherState) {
                        return BottomSheetMultiSelectList(
                          selectedValues: teacherCoursesCubit.selectedCourses,
                          list: teacherCoursesCubit.currentCourseList ?? [],
                          loading: sheetTeacherState is LoadingTeacherCourse,
                          titleHint: "select_target_courses".tr(),
                          onConfirm: teacherCoursesCubit.onCoursesConfirmed,
                        );
                      },
                    );
                  },
                );
              },
            ),
            SizedBox(height: edge),
            TitleText(text: 'exam_scope'.tr(), fontSize: 14, color: blue800, align: TextAlign.start),
            SizedBox(height: edge / 4),
            BlocBuilder<SubjectTreeCubit, SubjectTreeStates>(
              builder: (builderContext, subjectState) {
                final count = subjectTreeCubit.selectedTree.length;
                return PressScale(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (_) {
                        return BlocBuilder<SubjectTreeCubit, SubjectTreeStates>(
                          bloc: subjectTreeCubit,
                          builder: (context, sheetSubjectState) {
                            return BottomSheetMultiSelectListRecursive(
                              selectedValues: subjectTreeCubit.selectedTree,
                              list: subjectTreeCubit.subjectTreeResponse,
                              loading: sheetSubjectState is Loading,
                              titleHint: "select_exam_scope".tr(),
                              onConfirm: subjectTreeCubit.onTreeConfirmed,
                            );
                          },
                        );
                      },
                    );
                  },
                  child: Container(
                    height: 50,
                    padding: .symmetric(horizontal: edge),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(radiusInput),
                      border: Border.all(color: blue300, width: 1),
                    ),
                    child: Row(
                      children: [
                        SubTitleText(
                          text: count > 0
                              ? "selected_lessons_count".tr(args: [count.toString()])
                              : "select_exam_scope".tr(),
                          align: .start,
                          color: count > 0 ? blue800 : blue300,
                        ),
                        Spacer(),
                        Transform.rotate(
                          angle: !(context.locale.languageCode == "ar") ? 3.14 : 0,
                          child: SvgPicture.asset(Assets.svgsArrowLeft),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: edge),
            BlocBuilder<AddExamCubit, AddExamStates>(
              builder: (context, state) {
                return BottomSheetButton(
                  valueText: addExamCubit.selectedKeyForSorting?.tr(),
                  hint: "select_question_order".tr(),
                  title: "question_order".tr(),
                  sheetBuilder: (context) => BlocProvider.value(
                    value: addExamCubit,

                    child: BlocBuilder<AddExamCubit, AddExamStates>(
                      builder: (context, state2) {
                        return BottomSheetList(
                          value: addExamCubit.selectedKeyForSorting,
                          list: addExamCubit.soringOptions,
                          onChange: (key) {
                            context.pop();
                            addExamCubit.setSelectedKeyForSorting(key);
                          },
                          loading: state2 is LoadingAddExams,
                          titleHint: "select_question_order".tr(),
                        );
                      },
                    ),
                  ),
                );
              },
            ),

            SizedBox(height: edge),
            TitleText(text: 'exam_questions'.tr(), fontSize: 14, color: blue800, align: TextAlign.start),
            SizedBox(height: edge / 4),
            PressScale(
              onTap: () async {
                // The question bank is scoped to a subject, so there is nothing
                // to open until one is chosen.
                final subjectId = selectedSubject?.id ?? widget.course?.subject?.id ?? widget.course?.subjectId;
                if (subjectId == null) {
                  context.showErrorToast("subject_hint".tr());
                  return;
                }
                var result = await context.pushNamed(
                  Routes.allQuestionsList,
                  arguments: {
                    'subjectId': subjectId,
                    'randomSorting': addExamCubit.selectedKeyForSorting == 'random_order_per_student',
                    'treeIds': subjectTreeCubit.selectedTree.map((i) => i.id.toString()).toList(),
                    'preselectedGps': selectedQuestionsNotifier.value.gpsQuestions,
                    'preselectedTeacher': selectedQuestionsNotifier.value.teacherQuestions,
                  },
                );
                if (result is Map<String, dynamic>) {
                  selectedQuestionsNotifier.value = (
                    gpsQuestions: (result['gps'] as List).cast<TeacherQuestionModel>(),
                    teacherQuestions: (result['teacher'] as List).cast<TeacherQuestionModel>(),
                    duration: result['duration'] as int,
                  );
                }
              },
              child: Container(
                height: 50,
                padding: .symmetric(horizontal: edge),
                decoration: BoxDecoration(
                  borderRadius: .circular(radiusInput),
                  border: .all(color: blue300),
                ),
                child: Row(
                  children: [
                    ValueListenableBuilder(
                      valueListenable: selectedQuestionsNotifier,
                      builder: (context, selected, _) {
                        final total = selected.gpsQuestions.length + selected.teacherQuestions.length;
                        if (total == 0) {
                          return SubTitleText(text: "select_question_hint".tr(), align: .start);
                        }
                        return SubTitleText(
                          text: 'selected_questions_and_duration'.tr(
                            args: ['$total', TimeHelper.formatDuration(selected.duration, context)],
                          ),
                          color: blue500,
                          fontSize: 14,
                          align: .start,
                        );
                      },
                    ),
                    Spacer(),

                    SubTitleText(text: "edit".tr(), align: .start, decoration: .underline),
                  ],
                ),
              ),
            ),

            SizedBox(height: edge),
            InputText(
              title: "time_period".tr(),
              hint: "enter_number_of_days".tr(),
              controller: examDurationController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              suffixIcon: SizedBox(
                width: 40,
                child: Center(child: SubTitleText(text: "days".tr())),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: edge, right: edge, top: edge, bottom: edge * 2),
        child: BlocConsumer<AddExamCubit, AddExamStates>(
          builder: (context, state) {
            return Row(
              children: [
                Expanded(
                  child: GoButton(
                    fun: () {
                      willSent = true;
                      final allQuestions = [
                        ...selectedQuestionsNotifier.value.gpsQuestions,
                        ...selectedQuestionsNotifier.value.teacherQuestions,
                      ];
                      if (examTitleController.text.isNotEmpty &&
                          teacherCoursesCubit.selectedCourses.isNotEmpty &&
                          allQuestions.isNotEmpty &&
                          examDurationController.text.isNotEmpty) {
                        showExamBottomSheet(
                          context,
                          args: SendExamArgs(
                            contentQuestions: selectedQuestionsNotifier.value.gpsQuestions
                                .map((q) => {'questionId': q.id, 'sortOrder': q.order})
                                .toList(),
                            questions: selectedQuestionsNotifier.value.teacherQuestions
                                .map((q) => {'questionId': q.id, 'sortOrder': q.order})
                                .toList(),
                            name: examTitleController.text,
                            numberOfDays: int.tryParse(examDurationController.text.toString()),
                            description: examDescriptionController.text,
                            isRandomize: addExamCubit.selectedKeyForSorting == 'random_order_per_student',
                            isDraft: false,
                            courseIds: teacherCoursesCubit.selectedCourses.map((c) => c.id ?? '').toList(),
                          ),
                        );
                      } else {
                        context.showErrorToast("empty_input".tr());
                      }
                    },
                    titleKey: "send_exam".tr(),
                    // Both buttons share one cubit, so keying the loader on the
                    // state alone spun them up together. Only the pressed one
                    // should show it.
                    loading: state is LoadingAddExams && willSent,
                  ),
                ),

                SizedBox(width: edge / 2),

                Expanded(
                  child: GoButton(
                    fun: () {
                      willSent = false;
                      addExamCubit.createExam(
                        args: SendExamArgs(
                          contentQuestions: selectedQuestionsNotifier.value.gpsQuestions
                              .map((q) => {'questionId': q.id, 'sortOrder': q.order})
                              .toList(),
                          questions: selectedQuestionsNotifier.value.teacherQuestions
                              .map((q) => {'questionId': q.id, 'sortOrder': q.order})
                              .toList(),
                          name: examTitleController.text,
                          numberOfDays: int.tryParse(examDurationController.text.toString()),
                          description: examDescriptionController.text,
                          isRandomize: addExamCubit.selectedKeyForSorting == 'random_order_per_student',
                          isDraft: true,
                          courseIds: teacherCoursesCubit.selectedCourses.map((c) => c.id ?? '').toList(),
                        ),
                      );
                    },
                    titleKey: "save".tr(),
                    btColor: secBlueColor,
                    textColor: mainBlueColor,
                    loading: state is LoadingAddExams && !willSent,
                  ),
                ),
              ],
            );
          },
          listener: (context, state) {
            state.whenOrNull(
              error: (error) {
                context.showErrorToast(error);
              },
              success: (data) {
                if (willSent) {
                  context.pop();
                }
                context.pop(true);
                context.showSuccessToast('create_exam_successfully'.tr());
              },
            );
          },
        ),
      ),
    );
  }
}
