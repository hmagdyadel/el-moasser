import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/input_text.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/teacher_inner_app_bar.dart';
import '../../../../core/helpers/extensions.dart';
import '../../data/models/teacher_courses.dart';
import '../../logic/edit_course/edit_course_cubit.dart';
import '../../logic/edit_course/edit_course_states.dart';

class TeacherEditCourseScreen extends StatefulWidget {
  final TeacherCoursesModel teacherCourse;
  const TeacherEditCourseScreen({super.key, required this.teacherCourse});

  @override
  State<TeacherEditCourseScreen> createState() => _TeacherEditCourseScreenState();
}

class _TeacherEditCourseScreenState extends State<TeacherEditCourseScreen> {
  final _nameController = TextEditingController();
  final _startDateController = TextEditingController();
  final _endDateController = TextEditingController();

  DateTime? _startDate;
  DateTime? _endDate;

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.teacherCourse.name ?? '';

    if (widget.teacherCourse.startDate != null) {
      _startDate = DateTime.tryParse(widget.teacherCourse.startDate!)?.toLocal();
      if (_startDate != null) {
        _startDateController.text = DateFormat('yyyy-MM-dd').format(_startDate!);
      }
    }

    if (widget.teacherCourse.endDate != null) {
      _endDate = DateTime.tryParse(widget.teacherCourse.endDate!)?.toLocal();
      if (_endDate != null) {
        _endDateController.text = DateFormat('yyyy-MM-dd').format(_endDate!);
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    super.dispose();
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

    if (_endDate == null) {
      context.showErrorToast("end_date_required".tr());
      return;
    }

    context.read<EditCourseCubit>().updateCourse(
      courseId: widget.teacherCourse.id ?? '',
      name: name,
      endDate: DateTime.utc(_endDate!.year, _endDate!.month, _endDate!.day).toIso8601String(),
      isArchived: widget.teacherCourse.isArchived ?? false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final gradeName = widget.teacherCourse.subject?.gradeName ?? '';
    final termName = widget.teacherCourse.subject?.term?.descriptions?.getNameByContext(context) ?? '';
    final subjectName = widget.teacherCourse.subject?.name ?? '';

    return BlocListener<EditCourseCubit, EditCourseStates>(
      listener: (context, state) {
        state.whenOrNull(
          success: () {
            final updatedCourse = widget.teacherCourse.copyWith(
              name: _nameController.text.trim(),
              endDate: _endDate?.toIso8601String(),
            );
            context.pop(updatedCourse);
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
          title: "edit_course".tr(),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(edge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SubTitleText(text: "edit_course_hint".tr(), color: blue900, fontSize: 16),
                SizedBox(height: edge * 0.8),
                InputText(
                  title: "course_name".tr(context: context),
                  hint: "course_name".tr(context: context),
                  controller: _nameController,
                ),
                SizedBox(height: edge * 0.8),
                InputText(
                  title: "teacher_grade".tr(context: context),
                  hint: "teacher_grade".tr(context: context),
                  controller: TextEditingController(text: gradeName),
                  isReadOnly: true,
                  fillColor: blue100,
                ),
                SizedBox(height: edge * 0.8),
                InputText(
                  title: "teacher_term".tr(context: context),
                  hint: "teacher_term".tr(context: context),
                  controller: TextEditingController(text: termName),
                  isReadOnly: true,
                  fillColor: blue100,
                ),
                SizedBox(height: edge * 0.8),
                InputText(
                  title: "subject".tr(context: context),
                  hint: "subject".tr(context: context),
                  controller: TextEditingController(text: subjectName),
                  isReadOnly: true,
                  fillColor: blue100,
                ),
                SizedBox(height: edge * 0.8),
                Row(
                  children: [
                    Expanded(
                      child: InputText(
                        title: "course_start_date".tr(),
                        hint: "select_date_hint".tr(),
                        controller: _startDateController,
                        isReadOnly: true,
                        fillColor: blue100,
                      ),
                    ),
                    SizedBox(width: edge * 0.8),
                    Expanded(
                      child: InputText(
                        title: "course_end_date".tr(),
                        hint: "select_date_hint".tr(),
                        controller: _endDateController,
                        isReadOnly: true,
                        enable: true,
                        onTap: _selectEndDate,
                        suffixIcon: IconButton(
                          onPressed: _selectEndDate,
                          icon: SvgPicture.asset(Assets.svgsDate),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.all(edge),
              child: BlocBuilder<EditCourseCubit, EditCourseStates>(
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
