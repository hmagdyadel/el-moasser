import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/features/teacher_exam/data/model/exams_response.dart';
import 'package:el_moasser_app/features/teacher_courses/data/models/teacher_courses.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';

import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/drag_handle.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

Future<String?> showExamOptionBottomSheet(
  BuildContext context,
  ExamModel exam, {
  TeacherCoursesModel? course,
  bool isArchived = false,
}) async {
  return await showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => _ExamOptionBottomSheet(exam: exam, course: course, isArchived: isArchived),
  );
}

class _ExamOptionBottomSheet extends StatefulWidget {
  final ExamModel exam;
  final TeacherCoursesModel? course;
  final bool isArchived;
  const _ExamOptionBottomSheet({required this.exam, this.course, this.isArchived = false});

  @override
  State<_ExamOptionBottomSheet> createState() => _ExamOptionBottomSheetState();
}

class _ExamOptionBottomSheetState extends State<_ExamOptionBottomSheet> {
  @override
  Widget build(BuildContext context) {
    final isArchived = widget.isArchived;
    final isSent = widget.exam.computedStatus == 'sent';

    return ClipRRect(
      borderRadius: BorderRadius.only(topLeft: Radius.circular(radius * 1.5), topRight: Radius.circular(radius * 1.5)),
      child: Container(
        padding: EdgeInsets.all(edge),
        color: whiteColor,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DragHandle(),
            SizedBox(height: edge * 0.4),

            if (isArchived) ...[
              // ─── Archived items: Restore + Delete ───
              _actionTile(
                icon: Assets.svgsRestoreCourse,
                label: "restore_from_archive".tr(),
                onTap: () {
                  context.pop("restore");
                },
              ),
              SizedBox(height: edge * 0.4),
              _actionTile(
                icon: Assets.svgsDeleteIcon,
                label: "delete_exam".tr(),
                iconColor: mainRedColor,
                onTap: () {
                  context.pop("delete");
                },
              ),
            ] else ...[
              // ─── Active items: Edit + Resend + Archive ───
              _actionTile(
                icon: Assets.svgsPin2,
                label: "edit_exam_details".tr(),
                onTap: () {
                  context.pop("edit");
                },
              ),
              SizedBox(height: edge * 0.4),
              if (isSent && widget.exam.hasStarted) ...[
                _actionTile(
                  icon: Assets.svgsResendHomework,
                  label: "resend".tr(),
                  onTap: () {
                    context.pop("resend");
                  },
                ),
                SizedBox(height: edge * 0.4),
              ],
              _actionTile(
                icon: Assets.svgsArchive,
                label: "add_to_archive".tr(),
                onTap: () {
                  context.pop("archive");
                },
              ),
            ],
            SizedBox(height: edge),
          ],
        ),
      ),
    );
  }

  Widget _actionTile({
    required String icon,
    required String label,
    required VoidCallback onTap,
    Color iconColor = blue800,
  }) {
    return PressScale(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(edge * 0.8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radiusInput),
          color: blue50,
        ),
        child: Row(
          children: [
            SvgPicture.asset(icon, colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn)),
            SizedBox(width: edge * 0.5),
            SubTitleText(text: label, fontSize: 16, color: blue800),
          ],
        ),
      ),
    );
  }
}
