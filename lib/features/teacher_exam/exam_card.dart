import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/features/teacher_exam/logic/exams_list/exams_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/constants/dimensions_constants.dart';
import '../../core/helpers/extensions.dart';
import '../../core/routing/route_arguments.dart';
import '../../core/routing/routes.dart';
import '../../core/services/navigation_service.dart';
import '../../core/theming/managers/color_manager.dart';
import '../../core/theming/widgets/contributor_label.dart';
import '../../core/theming/widgets/go_button.dart';
import '../../core/theming/widgets/subscribers_avatars_widget.dart';
import '../../core/theming/widgets/subtitle_text.dart';
import '../../core/theming/widgets/title_text.dart';
import '../../generated/assets.dart';
import '../teacher_courses/data/models/teacher_courses.dart';
import 'data/model/exams_response.dart';
import 'ui/widgets/exam_option_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';
class ExamCard extends StatelessWidget {
  const ExamCard({super.key, required this.exam, required this.courseName, this.course, this.isArchived = false, this.isLoading = false});
  final ExamModel exam;
  final bool courseName;
  final TeacherCoursesModel? course;
  final bool isArchived;
  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: () async {
        final result = await context.pushNamed(
          Routes.tExamDetailsScreen,
          arguments: ExamDetailsArgs(exam: exam, course: course, isArchived: isArchived),
        );
        if (result == true && context.mounted) {
          final cubit = context.read<ExamsCubit>();
          cubit.refreshExams();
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
                          Flexible(child: TitleText(text: exam.name ?? '', color: mainBlueColor, fontSize: 16)),
                          SizedBox(width: 5),
                          Flexible(
                            child: ContributorLabel(
                              // Missing flag is treated as "mine", so an
                              // unknown attribution is never credited.
                              isOwner: exam.isDistributedByOwner ?? true,
                              name: exam.contributorName,
                              imageUrl: exam.contributorProfileImage,
                              gender: exam.contributorGender,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      if(courseName)
                      SubTitleText(text: exam.courseName ?? 'اسم الكورس', color: blue600, fontSize: 14,),

                      Row(
                        children: [
                          SvgPicture.asset(Assets.svgsHomeWorkIcon),
                          SizedBox(width: 4),
                          SubTitleText(text:  exam.formattedDateRange, color: blue400, fontSize: 14),
                        ],
                      ),
                    ],
                  ),
                ),
                PressScale(
                  onTap: ()async {
                    final cubit = context.read<ExamsCubit>();
                    final navContext = NavigationService.navigatorKey.currentState?.context;
                    
                    String? result = await showExamOptionBottomSheet(context, exam, course: course, isArchived: isArchived);
                    if (result == null) return;

                    if (result == 'archive') {
                      bool success = await cubit.archiveQuiz(
                          courseQuiz: exam.courseQuizId!,
                          willArchived: true
                      );
                      if (success && navContext != null && navContext.mounted) {
                        navContext.showSuccessToast("exam_archived_successfully".tr());
                      }
                    } else if (result == 'restore') {
                      bool success = await cubit.archiveQuiz(
                          courseQuiz: exam.courseQuizId!,
                          willArchived: false
                      );
                      if (success && navContext != null && navContext.mounted) {
                        navContext.showSuccessToast("exam_restored_successfully".tr());
                      }
                    } else if (result == 'delete') {
                      bool success = await cubit.deleteQuiz(
                          courseQuizId: exam.courseQuizId!,
                      );
                      if (success && navContext != null && navContext.mounted) {
                        navContext.showSuccessToast("exam_deleted_successfully".tr());
                      }
                      } else if (result == 'edit') {
                        if (navContext != null && navContext.mounted) {
                          final editResult = await navContext.pushNamed(
                            Routes.editExam,
                            arguments: EditExamArgs(exam: exam, course: course),
                          );
                          if (editResult == true) {
                            cubit.refreshExams();
                          }
                        }
                      } else if (result == 'resend') {
                        if (navContext != null && navContext.mounted) {
                          final resendResult = await navContext.pushNamed(
                            Routes.resendExam,
                            arguments: ResendExamArgs(exam: exam),
                          );
                          if (resendResult == true) {
                            cubit.refreshExams();
                          }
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
                  subscribers:  exam.studentAvatars??[],
                  availableWidth: 80.w,
                  sizeScale: 0.55,
                ),
                SizedBox(width: edge * 0.15),
                if (exam.computedStatus == 'sent') ...[
                  TitleText(text: '${exam.solvedStudents ?? 0}', color: mainBlueColor, fontSize: 16),
                  SizedBox(width: edge * 0.15),
                  SubTitleText(
                    text: "/${exam.totalStudents ?? 0} ${"student_solved".tr()}",
                    color: mainBlueColor,
                    fontSize: 14,
                  ),
                ]
                else ...[
                  TitleText(text: "${exam.totalStudents ?? 0}", color: mainBlueColor, fontSize: 16),
                  SizedBox(width: edge * 0.15),
                  SubTitleText(text: "targeted_student".tr(), color: mainBlueColor, fontSize: 14),
                ]
                ,
                Spacer(),
                _buildStatusBadge(exam.computedStatus),
              ],
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildStatusBadge(String state) {
    // During the skeleton state the placeholder exam resolves to a "scheduled"
    // status, whose orange badge bleeds through the shimmer. Show a neutral
    // blue200 chip while loading instead of the status color.
    if (isLoading) {
      return GoButton(
        fun: () {},
        titleKey: 'scheduled'.tr(),
        w: 80,
        hi: 25,
        fontSize: 11,
        fontWeight: FontWeight.w400,
        btColor: blue200,
        textColor: blue200,
      );
    }
    return state=="sent"?
    GoButton(
      fun: () {},
      titleKey: 'sent'.tr(),
      w: 80,
      hi: 25,
      fontSize: 12,
      btColor: mainBlueColor,
      textColor: whiteColor,
      icon: Icon(Icons.check, color: whiteColor),
    ):
    state=='readytosend'?
    GoButton(
      fun: () {},
      titleKey: 'ready_to_send_date'.tr(),
      w: 80,
      hi: 25,
      fontSize: 11,
      fontWeight: FontWeight.w400,
      btColor: blue100,
      textColor: blue400,
    ):
    state=='archived'?
    GoButton(
      fun: () {},
      titleKey: 'archived_status'.tr(),
      w: 80,
      hi: 25,
      fontSize: 11,
      fontWeight: FontWeight.w400,
      btColor: blue200,
      textColor: blue700,
    ):
    GoButton(
        fun: () {},
        titleKey: 'scheduled'.tr(),
        w: 80,
        hi: 25,
        fontSize: 11,
        fontWeight: FontWeight.w400,
        btColor: mainOrangeColor,
        textColor:whiteColor

    );
  }
}
