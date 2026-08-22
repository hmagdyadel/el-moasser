import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/theming/widgets/go_button.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import '../../../../../core/theming/widgets/x_button.dart';

import 'package:el_moasser_app/features/teacher_courses/data/models/teacher_courses.dart';
import 'package:el_moasser_app/core/models/subscribers_model.dart';

import '../../logic/course_student_details_cubit.dart';
import '../../logic/course_student_details_states.dart';

void showConfirmDeleteStudentFromCourseBottomSheet(
  BuildContext context, {
  required TeacherCoursesModel course,
  required SubscriberModel subscriber,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => BlocProvider.value(
      value: context.read<CourseStudentDetailsCubit>(),
      child: _ConfirmDeleteStudentFromCourseBottomSheet(course: course, subscriber: subscriber),
    ),
  );
}

class _ConfirmDeleteStudentFromCourseBottomSheet extends StatefulWidget {
  final TeacherCoursesModel course;
  final SubscriberModel subscriber;
  const _ConfirmDeleteStudentFromCourseBottomSheet({required this.course, required this.subscriber});

  @override
  State<_ConfirmDeleteStudentFromCourseBottomSheet> createState() =>
      _ConfirmDeleteStudentFromCourseBottomSheetState();
}

class _ConfirmDeleteStudentFromCourseBottomSheetState extends State<_ConfirmDeleteStudentFromCourseBottomSheet> {

  @override
  Widget build(BuildContext context) {
    final cubit=context.read<CourseStudentDetailsCubit>();
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: BlocConsumer<CourseStudentDetailsCubit, CourseStudentDetailsStates>(
        listener: (context, state) {
          state.whenOrNull(
            success: (_) {
              context.pop();
              // After successful deletion, refresh the courses list
              cubit.getTeacherStudentsInCourse(
                courseId: widget.course.id!,
                studentId: widget.subscriber.id!,
                chart: "interaction",
              );
            },
            error: (msg) {
              context.showErrorToast(msg);
            }
          );
        },
        builder: (context, state) {
          final isLoading = state is LoadingCourseStudentDetails;
          return ClipRRect(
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
                  XButton(onTap: () => context.pop(), iconColor: mainRedColor),
                  SizedBox(height: edge * 0.4),
                  TitleText(text: "remove_student_from_course".tr(), color: mainRedColor, fontSize: 16),
                  SizedBox(height: edge * 0.4),
                  SubTitleText(
                    text: "remove_student_from_course_hint".tr(args: [widget.subscriber.fullName ?? "", widget.course.name ?? ""]),
                    align: TextAlign.start,
                    color: blue800,
                    fontSize: 16,
                  ),
                  SizedBox(height: edge * 1.8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: GoButton(
                          fun: isLoading ? () {} : () => cubit.deleteStudentFromCourse(courseId: widget.course.id!, studentId: widget.subscriber.id!), 
                          titleKey:  "delete".tr(),
                          btColor: mainRedColor,
                          loading: isLoading,
                        ),
                      ),
                      SizedBox(width: edge * 0.4),
                      Expanded(
                        child: GoButton(
                          fun: isLoading ? () {} : () => context.pop(),
                          titleKey: "back".tr(),
                          btColor: secBlueColor,
                          textColor: mainBlueColor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: edge),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
