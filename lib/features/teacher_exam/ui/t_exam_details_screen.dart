import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/time_helper.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/models/subscribers_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/routing/route_arguments.dart';
import '../../../core/routing/routes.dart';
import '../../../core/services/navigation_service.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/inner_app_bar.dart';
import '../../../core/theming/widgets/profile_image_widget.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import '../../teacher_courses/data/models/teacher_courses.dart';
import '../../../core/constants/app_enums.dart';
import '../data/model/exams_response.dart';
import '../data/model/quiz_tracker_model.dart';
import '../logic/quiz_tracker/quiz_tracker_cubit.dart';
import '../logic/quiz_tracker/quiz_tracker_state.dart';
import '../logic/exams_list/exams_cubit.dart';
import '../../../core/helpers/extensions.dart';
import 'widgets/exam_option_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class TExamDetailsScreen extends StatefulWidget {
  final ExamModel exam;
  final TeacherCoursesModel? course;
  final bool isArchived;

  const TExamDetailsScreen({super.key, required this.exam, this.course, this.isArchived = false});

  @override
  State<TExamDetailsScreen> createState() => _TExamDetailsScreenState();
}

class _TExamDetailsScreenState extends State<TExamDetailsScreen> {
  Timer? _timelineTimer;

  @override
  void initState() {
    super.initState();
    _startTimelineTimer();
  }

  /// The timeline bar is derived from wall-clock time, so it has to be
  /// refreshed while the screen stays open. Only ticks while the quiz window is
  /// still running — a finished quiz sits at 1.0 and needs no timer.
  void _startTimelineTimer() {
    if ((widget.exam.timelineProgress ?? 1.0) >= 1.0) return;

    _timelineTimer = Timer.periodic(const Duration(minutes: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {});
      if ((widget.exam.timelineProgress ?? 1.0) >= 1.0) timer.cancel();
    });
  }

  @override
  void dispose() {
    _timelineTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final examDetail = widget.exam;
 //   final courseDetails = widget.course;
    return Scaffold(
      appBar: InnerAppBar(
        title: examDetail.name ?? "",
        backGroundColor: whiteColor,
        backBt: true,

        actions: [
          _buildStatusBadge( examDetail.computedStatus),
          PressScale(
            behavior: HitTestBehavior.opaque,
            onTap: () async {
              String? result = await showExamOptionBottomSheet(context, examDetail, course: widget.course, isArchived: widget.isArchived);
              if (!context.mounted) return;
              if (result == 'archive') {
                bool success = await context.read<ExamsCubit>().archiveQuiz(
                  courseQuiz: examDetail.courseQuizId!,
                  willArchived: true,
                );
                if (success && context.mounted) {
                  context.pop(true);
                  NavigationService.navigatorKey.currentContext?.showSuccessToast("exam_archived_successfully".tr());
                }
              } else if (result == 'restore') {
                bool success = await context.read<ExamsCubit>().archiveQuiz(
                  courseQuiz: examDetail.courseQuizId!,
                  willArchived: false,
                );
                if (success && context.mounted) {
                  context.pop(true);
                  NavigationService.navigatorKey.currentContext?.showSuccessToast("exam_restored_successfully".tr());
                }
              } else if (result == 'delete') {
                bool success = await context.read<ExamsCubit>().deleteQuiz(
                  courseQuizId: examDetail.courseQuizId!,
                );
                if (success && context.mounted) {
                  context.pop(true);
                  NavigationService.navigatorKey.currentContext?.showSuccessToast("exam_deleted_successfully".tr());
                }
              } else if (result == 'edit') {
                final editResult = await context.pushNamed(
                  Routes.editExam,
                  arguments: EditExamArgs(exam: examDetail, course: widget.course),
                );
                if (editResult == true && context.mounted) {
                  context.pop(true);
                }
              } else if (result == 'resend') {
                final resendResult = await context.pushNamed(
                  Routes.resendExam,
                  arguments: ResendExamArgs(exam: examDetail),
                );
                if (resendResult == true && context.mounted) {
                  context.pop(true);
                }
              }
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: edge),
              child: SvgPicture.asset(Assets.svgsDottedMenu, colorFilter: ColorFilter.mode(mainBlueColor, BlendMode.srcIn)),
            ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: BlocBuilder<QuizTrackerCubit, QuizTrackerState>(
              builder: (context, state) {
                final students = context.read<QuizTrackerCubit>().students;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildBanner(examDetail: examDetail, ),
                    Expanded(
                      child: state.maybeWhen(
                        loading: () => Center(child: CircularProgressIndicator(color: mainBlueColor)),
                        error: (message) => Center(child: SubTitleText(text: message, color: blue600)),
                        orElse: () {
                          if (students.isEmpty) {
                            return Center(child: SubTitleText(text: "no_students_yet".tr(), color: blue600));
                          }
                          return ListView.separated(
                            separatorBuilder: (_, index) {
                              return SizedBox(height: edge * 0.4);
                            },
                            itemCount: students.length,
                            itemBuilder: (context, index) {
                              return _buildStudentCard(students[index]);
                            },
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBanner({required ExamModel examDetail, TeacherCoursesModel? courseDetails}) {
    final tracker = context.read<QuizTrackerCubit>().tracker;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: edge * 0.5, horizontal: edge),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(edge * 0.6),
            decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInput)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: .start,mainAxisAlignment: .start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,mainAxisAlignment: .start,

                        children: [
                          TitleText(text: tracker?.subjectName ?? courseDetails?.subject?.name ?? '', fontSize: 14, color: blue700),
                          SubTitleText(text: tracker?.gradeName ?? courseDetails?.subject?.gradeName ?? "", color: blue600, fontSize: 12),
                        ],
                      ),
                    ),
                    GoButton(
                      fun: () {},
                      w: 100,
                      hi: 34,
                      fontSize: 14,
                      icon:Transform.rotate(
                        angle: context.locale.languageCode=="ar" ? 0:3.14 ,
                        child: SvgPicture.asset(
                          Assets.svgsGoArrow,
                          width: 20,
                        ),
                      ),
                      titleKey: "questions_count".tr(args: ["${tracker?.totalQuestions ?? examDetail.questionCount ?? 0}"]),
                    ),
                  ],
                ),
                SizedBox(height: edge,),
                if(examDetail.startDate!=null && examDetail.dueDate!=null)
                  ...[
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(edge * 0.35),
                          margin: EdgeInsets.zero,
                          decoration: BoxDecoration(
                            color: mainGreenColor,
                            borderRadius: BorderRadius.circular(keyboardRadius),
                          ),
                          child: SvgPicture.asset(
                            Assets.svgsCheck,
                            colorFilter: ColorFilter.mode(whiteColor, BlendMode.srcIn),
                            width: 9,
                            height: 9,
                          ),
                        ),

                        Expanded(
                          child: LinearProgressIndicator(
                            color: mainGreenColor,
                            backgroundColor: blue200,
                            value: examDetail.timelineProgress ?? 0,
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.all(edge * 0.35),
                          decoration: BoxDecoration(color: blue200, shape: BoxShape.circle),
                          child: SvgPicture.asset(
                            Assets.svgsProgressEnd,
                            colorFilter: ColorFilter.mode(mainBlueColor, BlendMode.srcIn),
                            width: 13,
                            height: 13,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: edge/2,),
                    Row(
                      children: [
                        SubTitleText(text:TimeHelper.formatDate(examDetail.startDate.toString()),fontSize: 12,),
                        Spacer(),
                        SubTitleText(text: TimeHelper.formatDate(examDetail.dueDate.toString()),fontSize: 12,),
                      ],
                    ),
                  ]

              ],
            ),
          ),
          Container(
            width: width - edge * 1.4,
            height: edge * 0.3,
            decoration: BoxDecoration(
              color: blue200,
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(radius), bottomRight: Radius.circular(radius)),
            ),
          ),
          SizedBox(height: edge * 0.75),
          Row(
            children: [
              TitleText(
                text: "subscribed_students".tr(args: ["${tracker?.students?.length ?? examDetail.studentAvatars?.length ?? 0}"]),
                color: blue800,
                fontSize: 18,
              ),
            ],
          ),
        ],
      ),
    );
  }

  SubscriberModel? _findStudentInfo(String? studentId) {
    if (studentId == null) return null;
    if (widget.course?.studentList != null) {
      try {
        return widget.course!.studentList!.firstWhere((s) => s.id == studentId || s.identityUserId == studentId);
      } catch (e) {
        // Ignore if not found
      }
    }
    if (widget.exam.studentAvatars != null) {
      try {
        return widget.exam.studentAvatars!.firstWhere((s) => s.id == studentId || s.identityUserId == studentId);
      } catch (e) {
        // Ignore if not found
      }
    }
    return null;
  }

  Widget _buildStudentCard(QuizTrackerItem student) {
    final bool solved = student.submissionId != null || student.scorePercentage != null;
    final subscriberInfo = _findStudentInfo(student.studentId);
    final profileImage = student.profileImage ?? subscriberInfo?.profileImage ?? "";
    final gender = student.gender ?? subscriberInfo?.gender ?? "";

    return Container(
      padding: EdgeInsets.all(edge * 0.75),
      margin: EdgeInsets.symmetric(horizontal: edge),
      decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInput)),
      child: Row(
        children: [
          Material(
            shape: const CircleBorder(),
            color: mainBlueColor, // BORDER COLOR
            child: Padding(
              padding: const EdgeInsets.all(2), // BORDER WIDTH
              child: ClipOval(
                child: SizedBox(
                  width: 50,
                  height: 50,
                  child: profileImageWidget(
                    profileImage,
                    isMale: gender != GenderTypeEnum.female.name && gender != 'female',
                    isTeacher: false,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: edge * 0.5),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitleText(text: student.studentName ?? '', color: mainBlueColor, fontSize: 16),
                SizedBox(height: edge * 0.25),
                SubTitleText(text: _statusLabel(student), fontSize: 14, color: blue600),
              ],
            ),
          ),
          if (solved && student.scorePercentage != null)
            SizedBox(
              width: 60.w,
              height: 60.w,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 50.w,
                    height: 50.w,
                    child: CircularProgressIndicator(
                      value: (student.scorePercentage?.toDouble() ?? 0) / 100,
                      strokeWidth: 4,
                      backgroundColor: whiteColor,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        getColor((student.scorePercentage?.toDouble() ?? 0) / 100),
                      ),
                    ),
                  ),
                  TitleText(text: "${student.scorePercentage}%", fontSize: 14, color: getColor((student.scorePercentage?.toDouble() ?? 0) / 100))

                ],
              ),
            )
          else if(student.status=='Opened')
            SvgPicture.asset(Assets.svgsUnread,colorFilter: .mode(mainOrangeColor, .srcIn),)
          else
            SvgPicture.asset(Assets.svgsUnread),
        ],
      ),
    );
  }

  String _statusLabel(QuizTrackerItem student) {
    if (student.submissionId != null && student.scorePercentage != null) {
      final dateTime = DateTime.parse(student.actionDate??'').toLocal();
      final time = DateFormat('hh:mm a').format(dateTime);
      final date = DateFormat('yyyy-MM-dd').format(dateTime);
      const lrm = '\u200E';

      final text =
          '${"solved".tr()} $lrm$time$lrm • $lrm$date$lrm';
      return text;
    }
    if(student.status=='Opened')
      {

        final dateTime = DateTime.parse(student.actionDate??'').toLocal();
        final time = DateFormat('hh:mm a').format(dateTime);
        final date = DateFormat('yyyy-MM-dd').format(dateTime);
        const lrm = '\u200E';

        final text =
            '${"read".tr()} $lrm$time$lrm • $lrm$date$lrm';
        return text;
      }
    return "not_solved_yet".tr();
  }
  Color getColor(double percentage){
    if(percentage>0.9) {
      return mainGreenColor;
    }
    else if(percentage>0.70) {
      return mainOrangeColor;
    }
    else
      {
        return mainRedColor;
      }
  }
  Widget _buildStatusBadge(String state) {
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
