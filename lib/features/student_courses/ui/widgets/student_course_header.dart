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
import '../../data/models/student_course_model.dart';
import '../../logic/student_courses_cubit.dart';
import 'student_course_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

/// Header for the student course details screen.
///
/// Mirrors [TeacherCourseHeader] but without the Share button — the student
/// keeps the back arrow, course-notifications icon, a ⋮ menu (archive / restore
/// / exit) and the local-ranking shortcut.
class StudentCourseHeader extends StatelessWidget {
  final StudentCourseModel course;
  final bool isArchived;

  const StudentCourseHeader({super.key, required this.course, this.isArchived = false});

  /// The course's archived state as of right now.
  ///
  /// [isArchived] is captured when the details screen is pushed and never
  /// changes afterwards, so archiving from this very menu left it describing
  /// the old state and the menu went on offering "add to archive". The toggle
  /// refreshes the cubit's lists, so those are the live answer — which side the
  /// course now sits on. Falls back to the pushed value when the course is in
  /// neither list, i.e. the lists have not been loaded on this route.
  bool _resolveIsArchived(BuildContext context) {
    final id = course.id;
    if (id == null) return isArchived;
    final cubit = context.read<StudentCoursesCubit>();
    if (cubit.archivedCoursesList.any((c) => c.id == id)) return true;
    if (cubit.currentCourseList.any((c) => c.id == id)) return false;
    return isArchived;
  }

  /// Circular teacher avatar, matching the style used in the course card.
  Widget _teacherAvatar() {
    final hasImage = course.teacherProfileImage != null && course.teacherProfileImage!.isNotEmpty;
    return Material(
      shape: const CircleBorder(side: BorderSide(color: blue500)),
      color: blue50,
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: ClipOval(
          child: hasImage
              ? SafeImageWidget(
                  imageUrl: course.teacherProfileImage!,
                  width: 28.r,
                  height: 28.r,
                  fit: BoxFit.cover,
                  fallbackWidget: SvgPicture.asset(
                    Assets.svgsPersonS,
                    width: 28.r,
                    height: 28.r,
                    fit: BoxFit.cover,
                  ),
                )
              : SvgPicture.asset(
                  Assets.svgsPersonS,
                  width: 28.r,
                  height: 28.r,
                  fit: BoxFit.cover,
                ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.fromLTRB(edge, MediaQuery.of(context).padding.top, edge, edge),
        child: Column(
          children: [
            Row(
              children: [
                PressScale(
                  onTap: () => context.pop(),
                  child: Container(
                    width: 40.w,
                    height: 40.h,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: blue50, shape: BoxShape.circle),
                    child: Icon(Icons.arrow_back_ios_new_outlined, color: mainBlueColor, size: 20),
                  ),
                ),
                SizedBox(width: edge * 0.45),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      TitleText(text: course.name ?? '', fontSize: 18, color: mainBlueColor),
                      SizedBox(height: edge * 0.2),
                      Row(
                        children: [
                          _teacherAvatar(),
                          SizedBox(width: edge * 0.35),
                          Expanded(
                            child: TitleText(
                              text: course.teacherName ?? '',
                              fontSize: 14,
                              color: blue600,
                              align: TextAlign.start,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                PressScale(
                  onTap: () => showStudentCourseBottomSheet(context, course, _resolveIsArchived(context)),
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
                (course.subject?.iconPath == null || course.subject!.iconPath!.isEmpty)
                    ? SvgPicture.asset(Assets.svgsDefaultIcon, width: 70.h, height: 60.h, fit: BoxFit.contain)
                    : SafeImageWidget(
                        imageUrl: course.subject!.iconPath!,
                        width: 70.h,
                        height: 60.h,
                        fit: BoxFit.contain,
                        fallbackWidget: SvgPicture.asset(
                          Assets.svgsDefaultIcon,
                          width: 70.h,
                          height: 60.h,
                          fit: BoxFit.contain,
                        ),
                      ),
                SizedBox(width: edge * 0.5),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TitleText(text: course.name ?? '', color: mainBlueColor, fontSize: 14),
                      if (course.subject?.gradeName != null && course.subject!.gradeName!.isNotEmpty && course.subject!.gradeName != 'null')
                        SubTitleText(text: course.subject!.gradeName!, color: blue500, fontSize: 14),
                      if (course.subject?.term?.descriptions?.getNameByContext(context) != null &&
                          course.subject!.term!.descriptions!.getNameByContext(context)!.isNotEmpty &&
                          course.subject!.term!.descriptions!.getNameByContext(context) != 'null')
                        SubTitleText(
                          text: course.subject!.term!.descriptions!.getNameByContext(context)!,
                          color: blue500,
                          fontSize: 14,
                        ),
                    ],
                  ),
                ),
                PressScale(
                  onTap: () {
                    context.pushNamed(Routes.studentCourseRanking, arguments: course.id);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: edge * 0.3, horizontal: edge * 0.4),
                    decoration: BoxDecoration(
                      color: blue50,
                      borderRadius: BorderRadius.circular(radiusInput),
                    ),
                    child: Column(
                      children: [
                        SvgPicture.asset(Assets.svgsTrophy),
                        SizedBox(height: edge * 0.3),
                        SubTitleText(text: "local_ranking".tr(), color: blue800, fontSize: 12),
                      ],
                    ),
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
