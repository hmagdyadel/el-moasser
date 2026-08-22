import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/input_text.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/teacher_inner_app_bar.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../../grades/logic/grades_cubit.dart';
import '../../../subjects/logic/subject_cubit.dart';
import '../../logic/create_course/create_course_cubit.dart';
import '../../logic/create_course/create_course_states.dart';
import '../widgets/teacher_educational_widget.dart';

class AddCourseScreen extends StatefulWidget {
  const AddCourseScreen({super.key});

  @override
  State<AddCourseScreen> createState() => _AddCourseScreenState();
}

class _AddCourseScreenState extends State<AddCourseScreen> {
  final _nameController = TextEditingController();
  final _startDateController = TextEditingController();
  final _endDateController = TextEditingController();

  DateTime? _startDate;
  DateTime? _endDate;

  @override
  void dispose() {
    _nameController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    super.dispose();
  }

  Future<void> _selectStartDate() async {
    final now = DateTime.now();
    //final today = DateTime(now.year, now.month, now.day);
    final selected = await showDatePicker(
      context: context,
      initialDate: _startDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 5),
      initialEntryMode: DatePickerEntryMode.calendarOnly,
    );

    if (selected != null) {
      _startDate = selected;
      _startDateController.text = DateFormat('yyyy-MM-dd').format(selected);
      // Clear or adjust end date if it is no longer valid (less than 2 days after start date)
      if (_endDate != null && _endDate!.difference(selected).inDays < 2) {
        _endDate = null;
        _endDateController.clear();
      }
    }
  }

  Future<void> _selectEndDate() async {
    if (_startDate == null) {
      context.showErrorToast("please_select_start_date_first".tr());
      return;
    }
    final minEndDate = _startDate!.add(const Duration(days: 2));
    final initialDate = _endDate != null && _endDate!.isAfter(minEndDate)
        ? _endDate!
        : minEndDate;

    final selected = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: minEndDate,
      lastDate: DateTime(_startDate!.year + 5),
      initialEntryMode: DatePickerEntryMode.calendarOnly,
    );

    if (selected != null) {
      _endDate = selected;
      _endDateController.text = DateFormat('yyyy-MM-dd').format(selected);
    }
  }

  void _submitCourse() {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      context.showErrorToast("course_name_required".tr());
      return;
    }
    if (name.length < 3) {
      context.showErrorToast("course_name_too_short".tr());
      return;
    }

    final gradesCubit = context.read<GradesCubit>();
    final subjectCubit = context.read<SubjectCubit>();

    final gradeId = gradesCubit.selectedGrade?.id;
    final termId = gradesCubit.selectedTerm?.id;
    final subjectId = subjectCubit.selectedSubject?.id;
    final trackId = subjectCubit.selectedSubject?.track?.id;

    if (gradeId == null) {
      context.showErrorToast("grade_required".tr());
      return;
    }
    if (termId == null) {
      context.showErrorToast("term_required".tr());
      return;
    }
    if (subjectId == null || trackId == null) {
      context.showErrorToast("subject_required".tr());
      return;
    }

    if (_startDate == null) {
      context.showErrorToast("start_date_required".tr());
      return;
    }
    if (_endDate == null) {
      context.showErrorToast("end_date_required".tr());
      return;
    }

    final now = DateTime.now().add(const Duration(seconds: 2));
    final DateTime finalStartDate = DateTime(
      _startDate!.year,
      _startDate!.month,
      _startDate!.day,
      now.hour,
      now.minute,
      now.second,
    );

    final DateTime finalEndDate = DateTime(
      _endDate!.year,
      _endDate!.month,
      _endDate!.day,
      now.hour,
      now.minute,
      now.second,
    );

    context.read<CreateCourseCubit>().createCourse(
      name: name,
      subjectId: subjectId,
      startDate: finalStartDate.toIso8601String(),
      endDate: finalEndDate.toIso8601String(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CreateCourseCubit, CreateCourseStates>(
      listener: (context, state) {
        state.whenOrNull(
          success: () {
            context.pop(true);
          },
          error: (message) {
            context.showErrorToast(message);
          },
        );
      },
      child: Scaffold(
        appBar: TeacherInnerAppBar(
          centerTitle: false,
          backGroundColor: whiteColor,
          backBt: true,
          title: "create_course".tr(),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(edge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SubTitleText(
                  text: "enter_course_information".tr(),
                  color: blue900,
                  fontSize: 16,
                  align: TextAlign.start,
                ),
                SizedBox(height: edge * 0.8),
                InputText(
                  title: "course_name".tr(context: context),
                  hint: "course_name".tr(context: context),
                  controller: _nameController,
                ),
                SizedBox(height: edge * 0.8),
                const TeacherEducationalWidget(),
                SizedBox(height: edge * 0.8),
                Row(
                  children: [
                    Expanded(
                      child: InputText(
                        title: "course_start_date".tr(),
                        hint: "select_date_hint".tr(),
                        keyboardType: TextInputType.datetime,
                        onTap: _selectStartDate,
                        enable: true,
                        isReadOnly: true,
                        controller: _startDateController,
                        suffixIcon: IconButton(
                          onPressed: _selectStartDate,
                          icon: SvgPicture.asset(Assets.svgsDate),
                        ),
                      ),
                    ),
                    SizedBox(width: edge * 0.8),
                    Expanded(
                      child: InputText(
                        title: "course_end_date".tr(),
                        hint: "select_date_hint".tr(),
                        keyboardType: TextInputType.datetime,
                        onTap: _selectEndDate,
                        enable: true,
                        isReadOnly: true,
                        controller: _endDateController,
                        suffixIcon: IconButton(
                          onPressed: _selectEndDate,
                          icon: SvgPicture.asset(Assets.svgsDate),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: edge * 0.8),
                Row(
                  children: [
                    SubTitleText(
                      text: "cant_find_subject_or_grade".tr(),
                      color: blue700,
                      fontSize: 14,
                    ),
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: () {
                        context.pushNamed(Routes.teacherCompleteInformationSettingsScreen);
                      },
                      child: TitleText(
                        text: "edit_teaching_information".tr(),
                        color: mainBlueColor,
                        fontSize: 14,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.all(edge),
              child: BlocBuilder<CreateCourseCubit, CreateCourseStates>(
                builder: (context, state) {
                  return GoButton(
                    fun: _submitCourse,
                    titleKey: "save_changes".tr(),
                    loading: state is Loading,
                  );
                },
              ),
            ),
            SizedBox(height: edge),
          ],
        ),
      ),
    );
  }
}
