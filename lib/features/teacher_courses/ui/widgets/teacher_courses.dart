import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/routing/routes.dart';
import 'package:el_moasser_app/features/teacher_courses/data/models/teacher_courses.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/models/subscribers_model.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/empty_widget.dart';
import '../../../../core/theming/widgets/safe_image_widget.dart';
import '../../../../core/theming/widgets/subscribers_avatars_widget.dart';
import '../../../../core/theming/widgets/press_scale.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../logic/teacher_courses_main_cubit.dart';
import 'active_course_bottom_sheet.dart';

class TeacherCourses extends StatelessWidget {
  final bool isLoading;
  final List<TeacherCoursesModel> list;
  final bool isArchived;

  const TeacherCourses({
    super.key,
    this.isLoading = false,
    required this.list,
    this.isArchived = false,
  });

  @override
  Widget build(context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: edge),
      physics: const AlwaysScrollableScrollPhysics(),

      child: Skeletonizer(
        enabled: isLoading,
        effect: const ShimmerEffect(baseColor: blue50, highlightColor: blue100),
        child: Column(
          children: [
            SizedBox(height: edge),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TitleText(
                  text: isArchived
                      ? "archived_courses".tr(args: [list.length.toString()])
                      : "supervised_courses".tr(),
                  fontSize: 16,
                  color: mainBlueColor,
                ),
                Row(
                  children: [
                    if (!isArchived) ...[
                      PressScale(
                        onTap: () async {
                          final result = await context.pushNamed(
                            Routes.addCourse,
                          );
                          if (result == true) {
                            if (context.mounted) {
                              context.showSuccessToast(
                                "course_created_successfully".tr(),
                              );
                              context
                                  .read<TeacherCoursesMainCubit>()
                                  .getTeacherCourses();
                            }
                          }
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: edge * 0.5,
                            vertical: edge * 0.3,
                          ),
                          decoration: BoxDecoration(
                            color: mainBlueColor.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(radiusInput),
                          ),
                          child: Row(
                            children: [
                              TitleText(
                                text: "create".tr(),
                                fontSize: 14,
                                color: mainBlueColor,
                              ),
                              SizedBox(width: edge * 0.15),
                              Icon(Icons.add),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
            SizedBox(height: edge),
            list.isEmpty && !isLoading
                ? SizedBox(
                    height: MediaQuery.of(context).size.height * 0.6,
                    child: EmptyWidget(
                      iconUrl: Assets.svgsEmptySubjects,
                      title: isArchived
                          ? "no_archived_courses".tr()
                          : "no_courses_for_me".tr(),
                      subtitle: isArchived
                          ? "no_archived_courses_hint".tr()
                          : "create_course_hint".tr(),
                      haveButton: !isArchived,
                      onCustomButtonTap: isArchived
                          ? null
                          : () async {
                              final result = await context.pushNamed(
                                Routes.addCourse,
                              );
                              if (result == true) {
                                if (context.mounted) {
                                  context.showSuccessToast(
                                    "course_created_successfully".tr(),
                                  );
                                  context
                                      .read<TeacherCoursesMainCubit>()
                                      .getTeacherCourses();
                                }
                              }
                            },
                      customButtonLabel: isArchived
                          ? null
                          : "create_course".tr(),
                      customButtonColor: mainBlueColor.withValues(alpha: 0.15),
                    ),
                  )
                : ListView.separated(
                    itemCount: list.length,
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    separatorBuilder: (context, index) {
                      return SizedBox(height: edge / 2);
                    },
                    itemBuilder: (context, index) {
                      var item = list[index];

                      final bool isEnded = item.isEnded;

                      Widget imageWidget =
                          (item.subject?.iconPath == null ||
                              item.subject!.iconPath!.isEmpty)
                          ? SvgPicture.asset(
                              Assets.svgsDefaultIcon,
                              width: 75.w,
                              fit: BoxFit.fill,
                            )
                          : SafeImageWidget(
                              imageUrl: item.subject!.iconPath!,
                              width: 75.w,
                              fit: BoxFit.fill,
                              fallbackWidget: SvgPicture.asset(
                                Assets.svgsDefaultIcon,
                                width: 75.w,
                                fit: BoxFit.fill,
                              ),
                            );
                      final gradeAndTerm="${item.subject?.gradeName}.${ item.subject?.term?.name?.getNameByContext(context)}";
                      return PressScale(
                        onTap: () {
                          context.pushNamed(
                            Routes.teacherCourseDetailsScreen,
                            arguments: item,
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.all(edge * 0.8),
                          decoration: BoxDecoration(
                            color: blue50,
                            borderRadius: BorderRadius.circular(radiusInput),
                          ),
                          child: IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                isLoading
                                    ? Container(
                                        width: 75.w,
                                        decoration: const BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [blue100, blue50],
                                          ),
                                        ),
                                      )
                                    : Container(
                                        width: 75.w,
                                        decoration: BoxDecoration(
                                          border: !isEnded
                                              ? Border.all(color: mainBlueColor)
                                              : null,
                                          borderRadius: BorderRadius.circular(
                                            7,
                                          ),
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
                                                    color: Colors.black
                                                        .withValues(alpha: 0.7),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          7,
                                                        ),
                                                  ),
                                                  child: Center(
                                                    child: Container(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                            vertical:
                                                                edge * 0.1,
                                                            horizontal:
                                                                edge * 0.4,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color: whiteColor,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              10,
                                                            ),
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
                                SizedBox(
                                  width: edge * 0.8,
                                ), // Added spacing between image and content
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment
                                        .start, // Align content to the start
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: TitleText(
                                              text: item.name ?? '',
                                              color: mainBlueColor,
                                              fontSize: 16,
                                              align: .start,
                                            ),
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              SizedBox(width: edge * 0.2),
                                              PressScale(
                                                onTap: () async {
                                                  final result =
                                                      await showActiveCourseBottomSheet(
                                                        context,
                                                        item,
                                                      );
                                                  if (result != null &&
                                                      context.mounted) {
                                                    // The sheet reports these
                                                    // actions as strings, not
                                                    // as a course model, so
                                                    // archiving fell through to
                                                    // the generic "changes
                                                    // saved" message.
                                                    if (result == "deleted") {
                                                      context.showSuccessToast(
                                                        "course_deleted_successfully"
                                                            .tr(),
                                                      );
                                                    } else if (result ==
                                                        "archived") {
                                                      context.showSuccessToast(
                                                        "course_archived_successfully"
                                                            .tr(),
                                                      );
                                                    } else if (result ==
                                                        "restored") {
                                                      context.showSuccessToast(
                                                        "course_restored_successfully"
                                                            .tr(),
                                                      );
                                                    } else {
                                                      context.showSuccessToast(
                                                        "saved_edit_success"
                                                            .tr(),
                                                      );
                                                    }
                                                    // Silent: the toast above
                                                    // already reported the
                                                    // result, so the lists
                                                    // refresh in place instead
                                                    // of flashing skeletons.
                                                    context
                                                        .read<
                                                          TeacherCoursesMainCubit
                                                        >()
                                                        .getTeacherCourses(
                                                          isSilent: true,
                                                        );
                                                  }
                                                },
                                                child: Icon(
                                                  Icons.more_vert,
                                                  color: blue900,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: edge * 0.35),
                                      Divider(color: blue100, thickness: 1),
                                      TitleText(
                                        text: item.subject?.name ?? "",
                                        color: blue600,
                                        fontSize: 14,
                                      ),
                                      Row(
                                        children: [

                                          Expanded(child:   SubTitleText(
                                            text: gradeAndTerm,
                                            align: .start,
                                            color: blue500,
                                            fontSize: 14,
                                          )),
                                          Builder(
                                            builder: (context) {
                                              final int unreadCount =
                                                  item.unreadNotificationsCount ??
                                                  0;
                                              if (unreadCount == 0) {
                                                return const SizedBox.shrink();
                                              }

                                              return Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 6,
                                                      vertical: 2,
                                                    ),
                                                decoration: const BoxDecoration(
                                                  color: mainRedColor,
                                                  shape: BoxShape.circle,
                                                ),
                                                constraints:
                                                    const BoxConstraints(
                                                      minWidth: 20,
                                                      minHeight: 20,
                                                    ),
                                                alignment: Alignment.center,
                                                child: TitleText(
                                                  text: unreadCount.toString(),
                                                  color: whiteColor,
                                                  fontSize: 10,
                                                ),
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: edge * 0.15),
                                      Row(
                                        children: [
                                          SubscribersAvatarsWidget(
                                            subscribers: List.generate(
                                              (item.studentList?.length ?? 0) >=
                                                      3
                                                  ? 3
                                                  : item.studentList?.length ??
                                                        0,
                                              (i) {
                                                var student =
                                                    item.studentList![i];
                                                return SubscriberModel(
                                                  profileImage:
                                                      student.profileImage,
                                                );
                                              },
                                            ),
                                            availableWidth: 80.w,
                                            sizeScale: 0.55,
                                          ),
                                          SizedBox(width: edge * 0.15),
                                          SubTitleText(
                                            text: "students_count".tr(
                                              args: [
                                                (item.studentList?.length ?? 0)
                                                    .toString(),
                                              ],
                                            ),
                                            color: mainBlueColor,
                                            fontSize: 11,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }
}
