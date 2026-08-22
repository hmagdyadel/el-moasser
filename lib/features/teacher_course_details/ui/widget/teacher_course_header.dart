import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/safe_image_widget.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../../teacher_courses/data/models/teacher_courses.dart';
import '../../../teacher_courses/logic/teacher_courses_main_cubit.dart';
import '../../../teacher_courses/ui/widgets/active_course_bottom_sheet.dart';
import 'course_sharing_qr_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class TeacherCourseHeader extends StatelessWidget {
  final TeacherCoursesModel teacherCourse;
  final ValueChanged<TeacherCoursesModel>? onCourseUpdated;

  const TeacherCourseHeader({
    super.key,
    required this.teacherCourse,
    this.onCourseUpdated,
  });

  @override
  Widget build(BuildContext context) {
    final bool isEnded = teacherCourse.isEnded;

    Widget imageWidget =
        (teacherCourse.subject?.iconPath == null ||
            teacherCourse.subject!.iconPath!.isEmpty)
        ? SvgPicture.asset(
            Assets.svgsDefaultIcon,
            width: 56.w,
            height: 80.h,
            fit: BoxFit.fill,
          )
        : SafeImageWidget(
            imageUrl: teacherCourse.subject!.iconPath!,
            width: 56.w,
            height: 80.h,
            fit: BoxFit.fill,
            fallbackWidget: SvgPicture.asset(
              Assets.svgsDefaultIcon,
              width: 56.w,
              height: 80.h,
              fit: BoxFit.fill,
            ),
          );

    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          edge,
          MediaQuery.of(context).padding.top,
          edge,
          edge,
        ),
        child: Column(
          children: [
            Row(
              children: [
                PressScale(
                  onTap: () => context.pop(teacherCourse),
                  child: Container(
                    width: 40.w,
                    height: 40.h,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: blue50,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.arrow_back_ios_new_outlined,
                      color: mainBlueColor,
                      size: 20,
                    ),
                  ),
                ),
                SizedBox(width: edge * 0.45),
                TitleText(
                  text: teacherCourse.name ?? '',
                  fontSize: 20,
                  color: mainBlueColor,
                ),
                const Spacer(),
                PressScale(
                  onTap: () {
                    context.pushNamed(
                      Routes.notificationScreen,
                      arguments: {
                        'isCourse': true,
                        'courseId': teacherCourse.id,
                      },
                    );
                  },
                  child: SvgPicture.asset(
                    Assets.svgsNotificationIcon,
                    colorFilter: ColorFilter.mode(mode800, BlendMode.srcIn),
                  ),
                ),
                SizedBox(width: edge * 0.45),
                PressScale(
                  onTap: () async {
                    final result = await showActiveCourseBottomSheet(
                      context,
                      teacherCourse,
                    );
                    if (context.mounted && result != null) {
                      // Silent: this screen is being popped and the toast
                      // reports the result, so the courses list behind it
                      // updates in place instead of flashing skeletons.
                      if (result == "deleted") {
                        context
                            .read<TeacherCoursesMainCubit>()
                            .getTeacherCourses(isSilent: true);
                        context.pop();
                        context.showSuccessToast(
                          "course_deleted_successfully".tr(),
                        );
                      } else if (result == "archived") {
                        context
                            .read<TeacherCoursesMainCubit>()
                            .getTeacherCourses(isSilent: true);
                        context.pop();
                        context.showSuccessToast(
                          "course_archived_successfully".tr(),
                        );
                      } else if (result == "restored") {
                        context
                            .read<TeacherCoursesMainCubit>()
                            .getTeacherCourses(isSilent: true);
                        context.pop();
                        context.showSuccessToast(
                          "course_restored_successfully".tr(),
                        );
                      } else if (result is TeacherCoursesModel &&
                          onCourseUpdated != null) {
                        onCourseUpdated!(result);
                      }
                    }
                  },
                  child: SvgPicture.asset(
                    Assets.svgsDottedMenu,
                    colorFilter: ColorFilter.mode(mode800, BlendMode.srcIn),
                  ),
                ),
              ],
            ),
            SizedBox(height: edge * 2),
            Row(
              children: [
                Container(
                  width: 56.w,
                  height: 80.h,
                  decoration: BoxDecoration(
                    border: !isEnded ? Border.all(color: mainBlueColor) : null,
                    borderRadius: BorderRadius.circular(7),
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      imageWidget,
                      if (isEnded)
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.7),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Center(
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: edge * 0.1,
                                  horizontal: edge * 0.4,
                                ),
                                decoration: BoxDecoration(
                                  color: whiteColor,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: TitleText(
                                  text: "ended".tr(),
                                  color: mainBlueColor,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                SizedBox(width: edge * 0.5),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TitleText(
                      text: teacherCourse.name ?? '',
                      color: mainBlueColor,
                      fontSize: 14,
                    ),
                    if (teacherCourse.subject?.gradeName != null &&
                        teacherCourse.subject!.gradeName!.isNotEmpty)
                      SubTitleText(
                        text: teacherCourse.subject!.gradeName!,
                        color: blue500,
                        fontSize: 14,
                      ),
                    if (teacherCourse.subject?.term?.descriptions
                                ?.getNameByContext(context) !=
                            null &&
                        teacherCourse.subject!.term!.descriptions!
                            .getNameByContext(context)!
                            .isNotEmpty)
                      SubTitleText(
                        text: teacherCourse.subject!.term!.descriptions!
                            .getNameByContext(context)!,
                        color: blue500,
                        fontSize: 14,
                      ),
                  ],
                ),
                const Spacer(),
                Row(
                  children: [
                    PressScale(
                      onTap: () {
                        context.pushNamed(
                          Routes.courseStudentsRanking,
                          arguments: teacherCourse.id,
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: edge * 0.3,
                          horizontal: edge * 0.4,
                        ),
                        decoration: BoxDecoration(
                          color: blue50,
                          borderRadius: BorderRadius.circular(radiusInput),
                        ),
                        child: Column(
                          children: [
                            SvgPicture.asset(Assets.svgsTrophy),
                            SizedBox(height: edge * 0.3),
                            SubTitleText(
                              text: "local_ranking".tr(),
                              color: blue800,
                              fontSize: 12,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: edge * 0.3),
                    PressScale(
                      onTap: () {
                        showCourseSharingQrBottomSheet(context, teacherCourse);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: edge * 0.3,
                          horizontal: edge * 0.4,
                        ),
                        decoration: BoxDecoration(
                          color: blue50,
                          borderRadius: BorderRadius.circular(radiusInput),
                        ),
                        child: Column(
                          children: [
                            SvgPicture.asset(Assets.svgsAddNewChildChoices),
                            SizedBox(height: edge * 0.3),
                            SubTitleText(
                              text: "share".tr(),
                              color: blue800,
                              fontSize: 12,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
