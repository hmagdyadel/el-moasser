import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/press_scale.dart';
import '../../../../core/theming/widgets/safe_image_widget.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/profile_image_widget.dart';
import '../../../../generated/assets.dart';
import '../../data/models/student_course_model.dart';
import 'student_course_bottom_sheet.dart';

class StudentCourseCard extends StatelessWidget {
  final StudentCourseModel item;
  final bool isArchived;
  const StudentCourseCard({super.key, required this.item, this.isArchived = false});

  @override
  Widget build(BuildContext context) {
    final String subjectName = (item.subject?.name == null || item.subject?.name == 'null') ? '' : item.subject!.name!;

    final String gradeName = item.subject?.gradeName ?? '';
    final String termName = item.subject?.term?.name?.getNameByContext(context) ?? '';

    final List<String> gradeTermParts = [];
    if (gradeName.isNotEmpty && gradeName != 'null') gradeTermParts.add(gradeName);
    if (termName.isNotEmpty && termName != 'null') gradeTermParts.add(termName);
    final String gradeTermName = gradeTermParts.join(' . ');

    return PressScale(
      onTap: () {
        context.pushNamed(Routes.studentCourseDetailsScreen, arguments: {'course': item, 'isArchived': isArchived});
      },
      child: Container(
        padding: EdgeInsets.all(edge * 0.8),
        decoration: BoxDecoration(
          color: blue50,
          borderRadius: BorderRadius.circular(radiusInput),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                (item.subject?.iconPath == null || item.subject!.iconPath!.isEmpty)
                    ? SvgPicture.asset(
                        Assets.svgsDefaultIcon,
                        width: 70.h,
                        height: 70.h,
                        fit: BoxFit.contain,
                      )
                    : SafeImageWidget(
                        imageUrl: item.subject!.iconPath!,
                        width: 70.h,
                        height: 70.h,
                        fit: BoxFit.contain,
                        fallbackWidget: SvgPicture.asset(
                          Assets.svgsDefaultIcon,
                          width: 70.h,
                          height: 70.h,
                          fit: BoxFit.contain,
                        ),
                      ),
                SizedBox(width: edge * 0.5),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TitleText(
                        text: item.name ?? '',
                        color: mainBlueColor,
                        fontSize: 16,
                      ),
                      SizedBox(height: edge * 0.15),
                      if (subjectName.isNotEmpty) ...[
                        TitleText(
                          text: subjectName,
                          color: blue600,
                          fontSize: 14,
                        ),
                        SizedBox(height: edge * 0.15),
                      ],
                      if (gradeTermName.isNotEmpty)
                        SubTitleText(
                          text: gradeTermName,
                          color: blue500,
                          fontSize: 14,
                          align: .start,
                        ),
                      
                    ],
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Builder(
                      builder: (context) {
                        final int unreadCount = 0; // Mocked count
                        if (unreadCount == 0) return const SizedBox.shrink();
                        
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: const BoxDecoration(
                            color: mainRedColor,
                            shape: BoxShape.circle,
                          ),
                          constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
                          alignment: Alignment.center,
                          child: TitleText(text: unreadCount.toString(), color: whiteColor, fontSize: 10),
                        );
                      }
                    ),
                    SizedBox(width: edge * 0.2),
                    PressScale(
                      onTap: () {
                        showStudentCourseBottomSheet(context, item, isArchived);
                      },
                      child: Icon(Icons.more_vert, color: blue900),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: edge * 0.3),
            Divider(color: blue100),
            Row(
              children: [
                Material(
                  shape: const CircleBorder(
                    side: BorderSide(
                      color: blue500,
                    ),
                  ),
                  color: blue50,
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: ClipOval(
                      child: SizedBox(
                        width: 30.r,
                        height: 30.r,
                        child: profileImageWidget(
                          item.teacherProfileImage ?? "",
                          isMale: true,
                          isTeacher: true,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: edge * 0.4),
                Expanded(
                  child: TitleText(
                    text: item.teacherName ?? '',
                    color: blue600,
                    fontSize: 14,
                    align: TextAlign.start,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
