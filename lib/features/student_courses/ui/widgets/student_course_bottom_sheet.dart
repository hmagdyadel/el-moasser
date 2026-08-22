import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/services/navigation_service.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/drag_handle.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../generated/assets.dart';
import '../../data/models/student_course_model.dart';
import '../../logic/student_courses_cubit.dart';
import 'exit_course_confirmation_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

Future<dynamic> showStudentCourseBottomSheet(
  BuildContext context,
  StudentCourseModel course,
  bool isArchived,
) {
  return showModalBottomSheet<dynamic>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => _StudentCourseBottomSheet(course: course, isArchived: isArchived),
  );
}

class _StudentCourseBottomSheet extends StatelessWidget {
  final StudentCourseModel course;
  final bool isArchived;

  const _StudentCourseBottomSheet({required this.course, required this.isArchived});

  Future<void> _onToggleArchive(BuildContext context) async {
    if (course.id == null) return;
    // Read the cubit before popping — this sheet's context is gone afterwards.
    final cubit = context.read<StudentCoursesCubit>();
    context.pop();
    // No payload — the backend flips the archived flag; the cubit refreshes the
    // list silently, so this toast is the only feedback the student gets.
    final success = await cubit.toggleArchiveCourse(course.id!);
    if (!success) return;
    NavigationService.navigatorKey.currentContext?.showSuccessToast(
      isArchived
          ? "course_restored_successfully".tr()
          : "course_archived_successfully".tr(),
    );
  }

  void _onExitCourse(BuildContext context) {
    context.pop();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => ExitCourseConfirmationSheet(course: course),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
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
              DragHandle(),
              SizedBox(height: edge * 0.4),
              if (!isArchived) ...[
                // Archive Course
                PressScale(
                  onTap: () => _onToggleArchive(context),
                  child: Container(
                    padding: EdgeInsets.all(edge * 0.8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(radiusInput),
                      color: blue50,
                    ),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          Assets.svgsArchive,
                          colorFilter: ColorFilter.mode(blue800, BlendMode.srcIn),
                        ),
                        SizedBox(width: edge * 0.5),
                        SubTitleText(text: "add_to_archive".tr(), fontSize: 16, color: blue800),
                      ],
                    ),
                  ),
                ),
              ] else ...[
                // Restore Course
                PressScale(
                  onTap: () => _onToggleArchive(context),
                  child: Container(
                    padding: EdgeInsets.all(edge * 0.8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(radiusInput),
                      color: blue50,
                    ),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          Assets.svgsRestoreCourse,
                          colorFilter: ColorFilter.mode(blue800, BlendMode.srcIn),
                        ),
                        SizedBox(width: edge * 0.5),
                        SubTitleText(text: "restore_from_archive".tr(), fontSize: 16, color: blue800),
                      ],
                    ),
                  ),
                ),
              ],
              SizedBox(height: edge * 0.4),
              // Exit Course
              PressScale(
                onTap: () => _onExitCourse(context),
                child: Container(
                  padding: EdgeInsets.all(edge * 0.8),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(radiusInput), color: blue50),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        Assets.svgsDeleteIcon,
                        colorFilter: ColorFilter.mode(mainRedColor, BlendMode.srcIn),
                      ),
                      SizedBox(width: edge * 0.5),
                      SubTitleText(text: "exit_from_course".tr(), fontSize: 16, color: blue800),
                    ],
                  ),
                ),
              ),
              SizedBox(height: edge * 1.2),
            ],
          ),
        ),
      ),
    );
  }
}
