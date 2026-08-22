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

import '../../../../core/routing/routes.dart';
import '../../../../core/theming/widgets/bottom_sheet_button.dart';
import '../../../../core/theming/widgets/bottom_sheet_list.dart';
import '../../../../core/theming/widgets/bottom_sheet_multi_select_list.dart';
import '../../../../core/theming/widgets/bottom_sheet_multi_select_list_recursive.dart';
import '../../../../core/theming/widgets/multi_select_chips_button.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../subject_tree/logic/subject_tree_cubit.dart';
import '../../../subject_tree/logic/subject_tree_states.dart';
import '../../../teacher_courses/data/models/teacher_courses.dart';
import '../../../teacher_courses/logic/teacher_courses_main_cubit.dart';
import '../../../teacher_courses/logic/teacher_courses_main_state.dart';
import '../../../teacher_questions/data/models/teacher_question_model.dart';
import '../../data/model/exam_details_response.dart';
import '../../data/model/exams_response.dart';
import '../../data/model/send_exam_args.dart';
import '../../logic/add_exam/add_exams_cubit.dart';
import '../../logic/add_exam/add_exams_state.dart';
import '../../logic/exams_list/exams_cubit.dart';
import '../../logic/exams_list/exams_state.dart';
import 'send_exam_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class EditExam extends StatefulWidget {
  final ExamModel exam;
  final TeacherCoursesModel? course;

  const EditExam({super.key, required this.exam, this.course});

  @override
  State<EditExam> createState() => _EditExamState();
}

class _EditExamState extends State<EditExam> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _daysController = TextEditingController();
  bool? _lastPressedIsDraft;

  late final TeacherCoursesMainCubit teacherCoursesCubit =
      context.read<TeacherCoursesMainCubit>();
  late final SubjectTreeCubit subjectTreeCubit = context.read<SubjectTreeCubit>();
  late final AddExamCubit addExamCubit = context.read<AddExamCubit>();

  /// GPS (content) + teacher questions currently attached to the exam, plus
  /// their total duration — same shape AddExam uses.
  final ValueNotifier<
      ({
        List<TeacherQuestionModel> gpsQuestions,
        List<TeacherQuestionModel> teacherQuestions,
        int duration
      })> selectedQuestionsNotifier =
      ValueNotifier((gpsQuestions: [], teacherQuestions: [], duration: 0));

  /// A draft or scheduled exam can be fully edited (like AddExam); once sent
  /// it's read-only. The list API returns `status: "draft"` (no `isDraft`
  /// field), which computedStatus maps to "readytosend"; backend "upcoming"
  /// (scheduled but not yet started) is normalized to "scheduled" and treated
  /// the same.
  bool get _canFullEdit {
    final status = widget.exam.computedStatus;
    return status == 'readytosend' || status == 'scheduled';
  }

  String? get _subjectId =>
      widget.course?.subject?.id ?? widget.course?.subjectId;

  bool _detailsPopulated = false;

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.exam.name ?? "";
    _descriptionController.text = widget.exam.description ?? "";
    _daysController.text = widget.exam.numberOfDays?.toString() ?? "";

    // The tree cubit is provided once at the app root, so a scope picked while
    // creating or editing another exam is still selected here. Start clean.
    subjectTreeCubit.selectedTree = [];

    // For a fully-editable draft, seed the courses/scope selectors from the
    // course we're editing within (mirrors AddExam.initState).
    if (_canFullEdit && widget.course != null && _subjectId != null) {
      teacherCoursesCubit.currentSubjectId = _subjectId;
      teacherCoursesCubit.selectedCourses = [widget.course!];
      teacherCoursesCubit.getTeacherCourses(isArchived: false);
      subjectTreeCubit.getSubjectTree(_subjectId!);
    } else if (teacherCoursesCubit.currentCourseList?.isEmpty ?? true) {
      // Opened from the global quizzes screen (no course passed): load the
      // course list so the subject field can resolve "subject . grade . term"
      // by matching the exam's course name.
      teacherCoursesCubit.getTeacherCourses(isArchived: false);
    }

    // Load the full quiz definition (questions + order) to pre-populate.
    if (widget.exam.id != null) {
      context.read<ExamsCubit>().getExamDetails(widget.exam.id!);
    }
  }

  @override
  void dispose() {
    selectedQuestionsNotifier.dispose();
    _nameController.dispose();
    _descriptionController.dispose();
    _daysController.dispose();
    super.dispose();
  }

  /// Populate order + questions from the loaded quiz definition (once).
  void _populateFromDetails(ExamDetailsModel details) {
    if (_detailsPopulated) return;
    _detailsPopulated = true;

    addExamCubit.setSelectedKeyForSorting(
      details.isRandomize == true ? 'random_order_per_student' : 'custom_order',
    );

    final gps = <TeacherQuestionModel>[];
    final teacher = <TeacherQuestionModel>[];
    for (final item in details.questions ?? const <ExamDetailQuestion>[]) {
      final q = item.question;
      final isContent = q?.sourceContentQuestionId != null;
      final model = TeacherQuestionModel(
        id: isContent ? q!.sourceContentQuestionId : item.questionId,
        head: q?.head,
        body: q?.body,
        answerHint: q?.answerHint,
        duration: q?.duration,
        order: item.sortOrder ?? 0,
        isSelected: true,
        choicesList: q?.answers
            ?.map((a) => ChoiceModel(
                  id: a.id,
                  answer: a.body,
                  isCorrect: a.isCorrect ?? false,
                  sortOrder: a.sortOrder,
                ))
            .toList(),
      );
      if (isContent) {
        gps.add(model);
      } else {
        teacher.add(model);
      }
    }

    final duration = details.totalDuration ??
        [...gps, ...teacher].fold<int>(0, (s, q) => s + (q.duration ?? 0));
    selectedQuestionsNotifier.value =
        (gpsQuestions: gps, teacherQuestions: teacher, duration: duration);
  }

  @override
  Widget build(BuildContext context) {
    final isDraft = _canFullEdit;

    return BlocConsumer<ExamsCubit, ExamsStates>(
      listener: (context, state) {
        state.maybeWhen(
          detailsLoaded: (details) {
            if (isDraft) _populateFromDetails(details);
          },
          createSuccess: () {
            context.pop(true);
          },
          error: (message) {
            context.showErrorToast(message);
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: InnerAppBar(
            backBt: true,
            backGroundColor: whiteColor,
            title: "edit_exam_details".tr(),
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
                ),
                SizedBox(height: edge * 0.75),
                InputText(
                  title: "description".tr(),
                  hint: "exam_description_hint".tr(),
                  controller: _descriptionController,
                  maxLine: 6,
                ),
                SizedBox(height: edge),
                _buildSubjectField(),
                SizedBox(height: edge),
                _buildTargetCoursesField(isDraft),
                SizedBox(height: edge),
                _buildExamScopeField(isDraft),
                SizedBox(height: edge),
                _buildQuestionOrderField(isDraft),
                SizedBox(height: edge),
                _buildExamQuestionsField(isDraft),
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
            child: Builder(
              builder: (context) {
                final isLoading = state is LoadingExams;
                return Row(
                  children: [
                    SizedBox(width: edge),
                    if (isDraft) ...[
                      Expanded(
                        child: GoButton(
                          fun: () => _editExam(saveAsDraft: true),
                          titleKey: "save".tr(),
                          btColor: secBlueColor,
                          textColor: mainBlueColor,
                          loading: isLoading && _lastPressedIsDraft == true,
                        ),
                      ),
                      SizedBox(width: edge),
                      Expanded(
                        child: GoButton(
                          fun: _sendExam,
                          titleKey: "send".tr(),
                          loading: isLoading && _lastPressedIsDraft == false,
                        ),
                      ),
                    ] else ...[
                      Expanded(
                        child: GoButton(
                          fun: () => _editExam(saveAsDraft: false),
                          titleKey: "save".tr(),
                          loading: isLoading && _lastPressedIsDraft == false,
                        ),
                      ),
                    ],
                    SizedBox(width: edge),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }

  // ─────────────── Fields ───────────────

  /// Subject label like AddExam ("subject . grade . term"). Always read-only —
  /// the subject is fixed by the course the exam lives in.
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
                    text: _subjectText(context),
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

  Widget _buildTargetCoursesField(bool isDraft) {
    if (!isDraft) {
      return IgnorePointer(
        ignoring: true,
        child: Opacity(
          opacity: 0.6,
          child: MultiSelectChipsButton(
            selectedItems: [
              if ((widget.course?.name ?? widget.exam.courseName) != null)
                _CourseItem((widget.course?.name ?? widget.exam.courseName)!)
            ],
            hint: "select_target_courses".tr(),
            title: "target_courses".tr(),
            canOpen: false,
          ),
        ),
      );
    }

    return BlocBuilder<TeacherCoursesMainCubit, TeacherCoursesMainState>(
      builder: (context, _) {
        return MultiSelectChipsButton(
          selectedItems: teacherCoursesCubit.selectedCourses,
          hint: "select_target_courses".tr(),
          title: "target_courses".tr(),
          onRemove: teacherCoursesCubit.onCourseRemoved,
          sheetBuilder: (sheetContext) {
            return BlocBuilder<TeacherCoursesMainCubit, TeacherCoursesMainState>(
              bloc: teacherCoursesCubit,
              builder: (context, sheetState) {
                return BottomSheetMultiSelectList(
                  selectedValues: teacherCoursesCubit.selectedCourses,
                  list: teacherCoursesCubit.currentCourseList ?? [],
                  loading: sheetState is LoadingTeacherCourse,
                  titleHint: "select_target_courses".tr(),
                  onConfirm: teacherCoursesCubit.onCoursesConfirmed,
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildExamScopeField(bool isDraft) {
    if (!isDraft) {
      return _readOnlyField(
        title: 'exam_scope'.tr(),
        value: "",
        placeholder: "select_exam_scope".tr(),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleText(
          text: 'exam_scope'.tr(),
          fontSize: 14,
          color: blue800,
          align: TextAlign.start,
        ),
        SizedBox(height: edge / 4),
        BlocBuilder<SubjectTreeCubit, SubjectTreeStates>(
          builder: (context, _) {
            final count = subjectTreeCubit.selectedTree.length;
            return PressScale(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (_) {
                    return BlocBuilder<SubjectTreeCubit, SubjectTreeStates>(
                      bloc: subjectTreeCubit,
                      builder: (context, sheetState) {
                        return BottomSheetMultiSelectListRecursive(
                          selectedValues: subjectTreeCubit.selectedTree,
                          list: subjectTreeCubit.subjectTreeResponse,
                          loading: sheetState is Loading,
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
                padding: EdgeInsets.symmetric(horizontal: edge),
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
                      align: TextAlign.start,
                      color: count > 0 ? blue800 : blue300,
                    ),
                    const Spacer(),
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
      ],
    );
  }

  Widget _buildQuestionOrderField(bool isDraft) {
    if (!isDraft) {
      final details = context.read<ExamsCubit>().examDetails;
      final orderLabel = (details?.isRandomize == true
              ? "random_order_per_student"
              : "custom_order")
          .tr();
      return _readOnlyField(title: "question_order".tr(), value: orderLabel);
    }

    return BlocBuilder<AddExamCubit, AddExamStates>(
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
    );
  }

  Widget _buildExamQuestionsField(bool isDraft) {
    if (!isDraft) {
      final details = context.read<ExamsCubit>().examDetails;
      final count = details?.questionCount ?? (details?.questions?.length ?? 0);
      final duration = details?.totalDuration ??
          (details?.questions?.fold<int>(
                0,
                (sum, q) => sum + (q.question?.duration ?? 0),
              ) ??
              0);
      return _readOnlyField(
        title: 'exam_questions'.tr(),
        value: 'selected_questions_and_duration'.tr(args: ['$count', TimeHelper.formatDuration(duration, context)]),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleText(
          text: 'exam_questions'.tr(),
          fontSize: 14,
          color: blue800,
          align: TextAlign.start,
        ),
        SizedBox(height: edge / 4),
        PressScale(
          onTap: () async {
            if (_subjectId == null) return;
            final result = await context.pushNamed(
              Routes.allQuestionsList,
              arguments: {
                'subjectId': _subjectId!,
                'randomSorting':
                    addExamCubit.selectedKeyForSorting == 'random_order_per_student',
                'treeIds':
                    subjectTreeCubit.selectedTree.map((i) => i.id.toString()).toList(),
                'preselectedGps': selectedQuestionsNotifier.value.gpsQuestions,
                'preselectedTeacher': selectedQuestionsNotifier.value.teacherQuestions,
              },
            );
            if (result is Map<String, dynamic>) {
              selectedQuestionsNotifier.value = (
                gpsQuestions: (result['gps'] as List).cast<TeacherQuestionModel>(),
                teacherQuestions:
                    (result['teacher'] as List).cast<TeacherQuestionModel>(),
                duration: result['duration'] as int,
              );
            }
          },
          child: Container(
            height: 50,
            padding: EdgeInsets.symmetric(horizontal: edge),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(radiusInput),
              border: Border.all(color: blue300),
            ),
            child: Row(
              children: [
                ValueListenableBuilder(
                  valueListenable: selectedQuestionsNotifier,
                  builder: (context, selected, _) {
                    final total = selected.gpsQuestions.length +
                        selected.teacherQuestions.length;
                    if (total == 0) {
                      return SubTitleText(
                        text: "select_question_hint".tr(),
                        align: TextAlign.start,
                      );
                    }
                    return SubTitleText(
                      text: 'selected_questions_and_duration'.tr(
                        args: ['$total', TimeHelper.formatDuration(selected.duration, context)],
                      ),
                      color: blue500,
                      fontSize: 14,
                      align: TextAlign.start,
                    );
                  },
                ),
                const Spacer(),
                SubTitleText(
                  text: "edit".tr(),
                  align: TextAlign.start,
                  decoration: TextDecoration.underline,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// A read-only field styled like the subject box: label + a filled,
  /// non-interactive box. Used for the display-only widgets on sent exams.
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

  /// Subject label like AddExam: "subject . grade . term". Comes from the
  /// course the exam lives in (the exam endpoints don't return subject info).
  /// Falls back to exam details and then exam model fields.
  String _subjectText(BuildContext context) {
    // 1. The course the card was opened from (present when launched from a
    //    course's quizzes tab).
    final direct = widget.course;
    if (direct != null) {
      final text = _formatCourseSubject(context, direct);
      if (text.isNotEmpty) return text;
    }
    // 2. Opened from the global quizzes screen: no course is passed and the
    //    quiz payload omits subject/grade/term, so look the course up by name
    //    from the loaded teacher course list and format it just like AddExam.
    final matched = _matchExamCourse(context);
    if (matched != null) {
      final text = _formatCourseSubject(context, matched);
      if (text.isNotEmpty) return text;
    }
    // 3. Fallback: use data from the exam details response (if loaded).
    final details = context.read<ExamsCubit>().examDetails;
    if (details != null) {
      final parts = [
        details.subjectName,
        details.gradeName,
        details.termName,
      ].where((e) => e != null && e.isNotEmpty).toList();
      if (parts.isNotEmpty) return parts.join(" . ");
      // If no subject info, try courseName from details.
      if (details.courseName != null && details.courseName!.isNotEmpty) {
        return details.courseName!;
      }
    }
    // 4. Fallback: use data directly from the exam model.
    final parts = [
      widget.exam.subjectName,
      widget.exam.gradeName,
      widget.exam.termName,
    ].where((e) => e != null && e.isNotEmpty).toList();
    if (parts.isNotEmpty) return parts.join(" . ");
    // Last resort: show courseName from exam model.
    return widget.exam.courseName ?? '';
  }

  /// Formats a course as "subject . grade . term", exactly like AddExam.
  String _formatCourseSubject(BuildContext context, TeacherCoursesModel course) {
    final parts = [
      course.subjectName ?? course.subject?.name,
      course.subject?.gradeName,
      course.subject?.term?.name?.getNameByContext(context),
    ].where((e) => e != null && e.trim().isNotEmpty).toList();
    return parts.join(" . ");
  }

  /// Finds the course this exam belongs to in the loaded teacher course list,
  /// matching by course name — the only shared key the quiz payload carries.
  TeacherCoursesModel? _matchExamCourse(BuildContext context) {
    final name = (widget.exam.courseName ??
            context.read<ExamsCubit>().examDetails?.courseName)
        ?.trim();
    if (name == null || name.isEmpty) return null;
    for (final c in teacherCoursesCubit.currentCourseList ?? const []) {
      if ((c.name ?? '').trim() == name) return c;
    }
    return null;
  }

  // ─────────────── Submit ───────────────

  /// Save without distributing. For a draft/upcoming exam this includes the
  /// full definition (questions/order/courses); for a sent exam it's just the
  /// basic fields.
  void _editExam({required bool saveAsDraft}) {
    if (_nameController.text.isEmpty) return;

    final body = <String, dynamic>{
      'courseQuizId': widget.exam.courseQuizId,
      'name': _nameController.text,
      'description': _descriptionController.text,
      // The update endpoint reads `distributionIsDraft`; `isDraftDistribution`
      // is the response-side name and was ignored on the way in.
      'distributionIsDraft': saveAsDraft,
    };

    if (_daysController.text.isNotEmpty) {
      body['numberOfDays'] = int.tryParse(_daysController.text) ?? 0;
    }

    if (_canFullEdit) {
      final gps = selectedQuestionsNotifier.value.gpsQuestions;
      final teacher = selectedQuestionsNotifier.value.teacherQuestions;
      body['isRandomize'] =
          addExamCubit.selectedKeyForSorting == 'random_order_per_student';
      body['contentQuestions'] =
          gps.map((q) => {'questionId': q.id, 'sortOrder': q.order}).toList();
      body['questions'] =
          teacher.map((q) => {'questionId': q.id, 'sortOrder': q.order}).toList();
      body['courseIds'] =
          teacherCoursesCubit.selectedCourses.map((c) => c.id).toList();
    }

    setState(() => _lastPressedIsDraft = saveAsDraft);
    context.read<ExamsCubit>().updateQuiz(quizId: widget.exam.id!, body: body);
  }

  /// Distribute the exam. Mirrors homework: opens the schedule/now sheet in
  /// edit mode, which validates the due date against the course end date and
  /// calls updateQuiz.
  void _sendExam() {
    final gps = selectedQuestionsNotifier.value.gpsQuestions;
    final teacher = selectedQuestionsNotifier.value.teacherQuestions;

    if (_nameController.text.isEmpty ||
        teacherCoursesCubit.selectedCourses.isEmpty ||
        (gps.isEmpty && teacher.isEmpty)) {
      context.showErrorToast("empty_input".tr());
      return;
    }

    setState(() => _lastPressedIsDraft = false);
    showExamBottomSheet(
      context,
      args: SendExamArgs(
        name: _nameController.text,
        description: _descriptionController.text,
        isRandomize:
            addExamCubit.selectedKeyForSorting == 'random_order_per_student',
        isDraft: false,
        contentQuestions:
            gps.map((q) => {'questionId': q.id, 'sortOrder': q.order}).toList(),
        questions: teacher
            .map((q) => {'questionId': q.id, 'sortOrder': q.order})
            .toList(),
        courseIds:
            teacherCoursesCubit.selectedCourses.map((c) => c.id ?? '').toList(),
        numberOfDays: int.tryParse(_daysController.text),
      ),
      isEditMode: true,
      quizId: widget.exam.id,
      courseQuizId: widget.exam.courseQuizId,
      courseEndDate: DateTime.tryParse(widget.course?.endDate ?? ''),
    );
  }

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
}

class _CourseItem {
  final String name;
  _CourseItem(this.name);
}
