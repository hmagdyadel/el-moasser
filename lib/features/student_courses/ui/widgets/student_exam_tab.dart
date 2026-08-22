import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/helpers/time_helper.dart';
import 'package:el_moasser_app/core/routing/routes.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/features/lesson_contents/data/models/lesson_contents_response.dart';
import 'package:el_moasser_app/features/quiz/logic/quiz_cubit.dart';
import 'package:el_moasser_app/features/quiz/logic/quiz_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/empty_widget.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../data/models/student_course_model.dart';
import 'start_teacher_quiz.dart';

class StudentExamsTab extends StatelessWidget {
  const StudentExamsTab({super.key, required this.course});

  final StudentCourseModel course;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<QuizCubit>();
    return BlocBuilder<QuizCubit, QuizStates>(
      builder: (context, state) {
        return state.maybeWhen(
          initialQuiz: () => const SizedBox.shrink(),


          emptyQuizzes: () => LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: EmptyWidget(
                  iconUrl: Assets.svgsEmptySubjects,
                  title: "no_exams_yet".tr(),
                  subtitle: "no_exams_student_hint".tr(),
                ),
              ),
            ),
          ),
          successQuiz: (data) => handleSuccessResponse(cubit, course.subject?.track?.lang == "ar", course.id),

          orElse: () => handleSuccessResponse(cubit, course.subject?.track?.lang == "ar", course.id),
        );
      },
    );
  }

  Widget buildState(String state, {double? scorePercent, DateTime? endDate, required BuildContext con}) {
    Widget widget = Container();

    switch (state) {
      case 'Received':
        widget = Container(
          padding: .symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            borderRadius: .circular(35),
            color: TimeHelper.getTimeRemaining(endDate, con).isLessThanDay ? secondRedColor : blue100,
          ),
          child: SubTitleText(text: TimeHelper.getTimeRemaining(endDate, con).text, fontSize: 12),
        );
        break;
      case 'Opened':
        widget = Container(
          padding: .symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            borderRadius: .circular(35),
            color: TimeHelper.getTimeRemaining(endDate, con).isLessThanDay ? secondRedColor : blue100,
          ),
          child: SubTitleText(text: TimeHelper.getTimeRemaining(endDate, con).text, fontSize: 12),
        );
        break;
      case 'Submitted':
        widget = SizedBox(
          width: 60.w,
          height: 60.w,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 50.w,
                height: 50.w,
                child: CircularProgressIndicator(
                  value: scorePercent?.toDouble() ?? 0,
                  strokeWidth: 4,
                  backgroundColor: blue200,
                  valueColor: AlwaysStoppedAnimation<Color>(getColor(scorePercent?.toDouble() ?? 0)),
                ),
              ),
              TitleText(text: "$scorePercent%", fontSize: 14, color: getColor(scorePercent?.toDouble() ?? 0)),
            ],
          ),
        );
        break;
    }
    return widget;
  }

  Widget buildLabelState(String state, String? time) {
    Widget widget = Container();

    switch (state) {
      case 'Received':
        widget = Row(
          children: [
            CircleAvatar(
              radius: 9,
              backgroundColor: blue800,
              child: SvgPicture.asset(Assets.svgsCheck, colorFilter: .mode(whiteColor, .srcIn)),
            ),
            SizedBox(width: 6),
            SubTitleText(text: "not_sent_yet".tr(), fontSize: 14),
          ],
        );
        break;
      case 'Opened':
        widget = Row(
          children: [
            CircleAvatar(
              radius: 9,
              backgroundColor: blue800,
              child: SvgPicture.asset(Assets.svgsCheck, colorFilter: .mode(whiteColor, .srcIn)),
            ),
            SizedBox(width: 6),
            SubTitleText(text: "not_sent_yet".tr(), fontSize: 14),
          ],
        );
        break;
      case 'Submitted':
        widget = Row(
          children: [
            CircleAvatar(
              radius: 9,
              backgroundColor: mainGreenColor,
              child: SvgPicture.asset(Assets.svgsCheck, colorFilter: .mode(whiteColor, .srcIn)),
            ),
            SizedBox(width: 6),
            SubTitleText(text: "exam_completed".tr(), fontSize: 14, color: mainGreenColor),
            Spacer(),
            SubTitleText(text: time ?? "", fontSize: 14, color: blue500),
          ],
        );
        break;
    }
    return widget;
  }

  Widget handleSuccessResponse(QuizCubit cubit, bool isRTL, String? courseId) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: edge, right: edge, top: edge),
          child: TitleText(
            text: "${"course_exams".tr()} (${cubit.courseExamResponse?.totalCount ?? 0})",
            fontSize: 16,
            color: blue800,
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.all(edge),
            // Keeps the list pullable even when it doesn't fill the tab, so the
            // screen's RefreshIndicator gets its notification.
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: cubit.courseExamResponse?.quizzes?.length ?? 0,
            separatorBuilder: (context, index) => SizedBox(height: edge / 2),
            itemBuilder: (context, index) {
              var item = cubit.courseExamResponse!.quizzes![index];

              return GestureDetector(
                onTap: () async {
                  final dueDate = item.dueDate;

                  if (dueDate != null &&
                      DateTime.now().isBefore(dueDate) &&
                      item.trackerStatus != "Submitted") {
                    bool? result = await showTeacherQuizBottomSheet(context: context, quiz: item);

                    if (result == true && context.mounted) {
                      context.read<QuizCubit>().startQuizForCourse(
                        courseQuizId: item.courseQuizId!,
                        reminingTime: item.totalDuration ?? 0,
                      );

                      var arguments = {
                        "isResultAfterAllQuiz": true,
                        "teacherQuiz": true,
                        "isRTL": isRTL,
                        "lo": LearningObjectModel(name: item.quizName ?? "", id: item.quizId),
                      };

                      await context.pushNamed(Routes.quizLandingScreen, arguments: arguments);

                      if (context.mounted && courseId != null) {
                        cubit.getStudentQuizzesForCourse(courseId);
                      }
                    }
                  } else {
                    context.showErrorToast("ended_element".tr());
                  }
                },
                child: Container(
                  width: width.w,
                  padding: .all(edge),
                  decoration: BoxDecoration(color: blue50, borderRadius: .circular(radiusInput)),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: .start,
                              children: [
                                TitleText(text: item.quizName ?? "", color: mainBlueColor, fontSize: 16),
                                SizedBox(height: 8),
                                Row(
                                  children: [
                                    SvgPicture.asset(Assets.svgsHomeWorkIcon),
                                    SizedBox(width: 5),
                                    SubTitleText(
                                      text:
                                          "${TimeHelper.formatDate(item.startDate.toString())} - ${TimeHelper.formatDate(item.dueDate.toString())}",
                                      color: blue400,
                                      fontSize: 14,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          buildState(
                            item.trackerStatus!,
                            scorePercent: item.scorePercent,
                            endDate: item.dueDate,
                            con: context,
                          ),
                        ],
                      ),
                      SizedBox(height: 4),

                      Divider(color: blue100),
                      SizedBox(height: 4),
                      buildLabelState(item.trackerStatus!, TimeHelper.formatDate((item.dueDate.toString()))),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Color getColor(double percentage) {
    if (percentage > 0.9) {
      return mainGreenColor;
    } else if (percentage > 0.70) {
      return mainOrangeColor;
    } else {
      return mainRedColor;
    }
  }
}
