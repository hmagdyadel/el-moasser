import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/contributor_label.dart';
import '../../../core/theming/widgets/empty_widget.dart';
import '../../../core/theming/widgets/subscribers_avatars_widget.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../teacher_courses/data/models/teacher_courses.dart';
import '../data/model/homework_model.dart';
import '../logic/homework_cubit.dart';
import '../logic/homework_states.dart';
import 'widgets/homework_actions_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class TeacherHomeworkList extends StatefulWidget {
  const TeacherHomeworkList({super.key, required this.courseId, this.teacherCourse});

  final String courseId;
  final TeacherCoursesModel? teacherCourse;

  @override
  State<TeacherHomeworkList> createState() => _TeacherHomeworkListState();
}

class _TeacherHomeworkListState extends State<TeacherHomeworkList> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent * 0.8) {
      context.read<HomeworkCubit>().loadMoreHomework(courseId: widget.courseId);
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeworkCubit, HomeworkStates>(
      builder: (context, state) {
        final cubit = context.read<HomeworkCubit>();
        final isLoading = state is LoadingHomework;
        final homeworkList = cubit.homeworkList.where((h) => h.isArchived != true).toList();
        final isLoadingMore = cubit.isLoadingMore || state is LoadingMoreHomework;
        // An ended course is read-only — no new assignments may be created.
        final canAddHomework = !(widget.teacherCourse?.isEnded ?? false);

        return Skeletonizer(
          enabled: isLoading,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: edge),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TitleText(
                      text: "${"course_assignments".tr()} (${homeworkList.length})",
                      fontSize: 16,
                      color: mainBlueColor,
                    ),
                    if (canAddHomework)
                      PressScale(
                        onTap: () async {
                          final result = await context.pushNamed(Routes.createHomework, arguments: widget.teacherCourse);
                          if (result == true && context.mounted) {
                            context.showSuccessToast("assignment_created_successfully".tr());
                            context.read<HomeworkCubit>().getHomeworkList(courseId: widget.courseId);
                          }
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: edge * 0.5, vertical: edge * 0.3),
                          decoration: BoxDecoration(
                            color: secBlueColor,
                            borderRadius: BorderRadius.circular(radiusInput),
                          ),
                          child: Row(
                            children: [
                              TitleText(text: "add".tr(), color: mainBlueColor, fontSize: 14),
                              SizedBox(width: edge * 0.25),

                              Icon(Icons.add, color: mainBlueColor, size: 20, fontWeight: .bold),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
                SizedBox(height: edge),
                Expanded(
                  child: homeworkList.isEmpty && !isLoading
                      ? EmptyWidget(
                          iconUrl: Assets.svgsEmptySubjects,
                          title: "no_assignments".tr(),
                          subtitle: "no_assignments_hint".tr(),
                          backToHome: false,
                          haveButton: false,
                          customButtonLabel: canAddHomework ? "add".tr() : null,
                          onCustomButtonTap: canAddHomework
                              ? () async {
                                  final result = await context.pushNamed(Routes.createHomework, arguments: widget.teacherCourse);
                                  if (result == true && context.mounted) {
                                    context.showSuccessToast("assignment_created_successfully".tr());
                                    context.read<HomeworkCubit>().getHomeworkList(courseId: widget.courseId);
                                  }
                                }
                              : null,
                        )
                      : ListView.separated(
                          controller: _scrollController,
                          itemBuilder: (_, index) {
                            if (index >= homeworkList.length && !isLoading) {
                              return Center(
                                child: Padding(
                                  padding: EdgeInsets.all(edge),
                                  child: CircularProgressIndicator(color: mainBlueColor),
                                ),
                              );
                            }
                            final item = isLoading
                                ? HomeworkItemModel(id: '', name: 'اسم الواجب')
                                : homeworkList[index];
                            return _buildHomeworkCard(context, item);
                          },
                          separatorBuilder: (_, index) {
                            return SizedBox(height: edge / 2);
                          },
                          itemCount: isLoading
                              ? 5
                              : homeworkList.length + (isLoadingMore || cubit.hasMore ? 1 : 0),
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHomeworkCard(BuildContext context, HomeworkItemModel item) {
    final status = item.status;
    return PressScale(
      onTap: () async {
        final result = await Navigator.pushNamed(context, Routes.tHomeworkDetailsScreen, arguments: item);
        if (result == true && context.mounted) {
          final cubit = context.read<HomeworkCubit>();
          cubit.refreshHomework();
        }
      },
      child: Container(
        padding: EdgeInsets.all(edge * 0.8),
        decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInput)),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(child: TitleText(text: item.name ?? '', color: mainBlueColor, fontSize: 16)),
                          SizedBox(width: 5),
                          Flexible(
                            child: ContributorLabel(
                              // Missing flag is treated as "mine", so an
                              // unknown attribution is never credited.
                              isOwner: item.isCreatedByOwner ?? true,
                              name: item.creatorName,
                              imageUrl: item.creatorProfileImage,
                              gender: item.creatorGender,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          SvgPicture.asset(Assets.svgsHomeWorkIcon),
                          SizedBox(width: 4),
                          SubTitleText(text: item.formattedDateRange, color: blue400, fontSize: 14),
                        ],
                      ),
                    ],
                  ),
                ),
                PressScale(
                  onTap: () async {
                    String? result = await showHomeworkActionsBottomSheet(context, homeworkDetails: item);
                    if (!context.mounted) return;
                    if (result == 'archive') {
                      bool success = await context.read<HomeworkCubit>().archiveHomework(item);
                      if (success && context.mounted) {
                        context.showSuccessToast("assignment_archived_successfully".tr());
                      }
                    } else if (result == 'restore') {
                      bool success = await context.read<HomeworkCubit>().restoreHomework(item);
                      if (success && context.mounted) {
                        context.showSuccessToast("assignment_restored_successfully".tr());
                      }
                    } else if (result == 'delete') {
                      bool success = await context.read<HomeworkCubit>().deleteHomework(item);
                      if (success && context.mounted) {
                        context.showSuccessToast("assignment_deleted_successfully".tr());
                      }
                    }
                  },
                  child: SvgPicture.asset(
                    Assets.svgsDottedMenu,
                    colorFilter: ColorFilter.mode(blue900, BlendMode.srcIn),
                  ),
                ),
              ],
            ),
            SizedBox(height: edge * 0.3),
            Divider(color: blue100),
            Row(
              children: [
                SubscribersAvatarsWidget(
                  subscribers: item.studentAvatars ?? [],
                  availableWidth: 80.w,
                  sizeScale: 0.55,
                ),
                SizedBox(width: edge * 0.15),
                if (status == HomeworkStatus.sent) ...[
                  TitleText(text: "${item.solvedStudents ?? 0}", color: mainBlueColor, fontSize: 16),
                  SizedBox(width: edge * 0.15),
                  SubTitleText(
                    text: "/${item.totalStudents ?? 0} ${"student_solved".tr()}",
                    color: mainBlueColor,
                    fontSize: 14,
                  ),
                ] else ...[
                  TitleText(text: "${item.totalStudents ?? 0}", color: mainBlueColor, fontSize: 16),
                  SizedBox(width: edge * 0.15),
                  SubTitleText(text: "targeted_student".tr(), color: mainBlueColor, fontSize: 14),
                ],
                Spacer(),
                _buildStatusBadge(status),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(HomeworkStatus status) {
    switch (status) {
      case HomeworkStatus.sent:
        return GoButton(
          fun: () {},
          titleKey: 'sent'.tr(),
          w: 80,
          hi: 25,
          fontSize: 12,
          btColor: mainBlueColor,
          textColor: whiteColor,
          icon: Icon(Icons.check, color: whiteColor),
        );
      case HomeworkStatus.scheduled:
        return GoButton(
          fun: () {},
          titleKey: 'scheduled'.tr(),
          w: 90,
          hi: 25,
          fontSize: 12,
          btColor: mainOrangeColor,
          textColor: whiteColor,
          icon: SvgPicture.asset(
            Assets.svgsProgressEnd,
            colorFilter: ColorFilter.mode(whiteColor, BlendMode.srcIn,),
            width: 12,
            height: 12,
          ),
        );
      case HomeworkStatus.readyToSend:
        return GoButton(
          fun: () {},
          titleKey: 'ready_to_send'.tr(),
          w: 80,
          hi: 25,
          fontSize: 12,
          btColor: blue100,
          textColor: blue400,
        );
    }
  }
}
