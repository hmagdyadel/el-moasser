import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import '../../../core/helpers/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/services/navigation_service.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/inner_app_bar.dart';
import '../../../core/theming/widgets/profile_image_widget.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import '../../../core/constants/app_enums.dart';
import '../data/model/homework_model.dart';
import '../logic/homework_cubit.dart';
import '../logic/homework_states.dart';
import 'widgets/homework_actions_bottom_sheet.dart';
import 'widgets/homework_banner.dart';
import 'widgets/view_student_homework_bottomsheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class THomeworkDetailsScreen extends StatefulWidget {
  final HomeworkItemModel homework;

  const THomeworkDetailsScreen({super.key, required this.homework});

  @override
  State<THomeworkDetailsScreen> createState() => _THomeworkDetailsScreenState();
}

class _THomeworkDetailsScreenState extends State<THomeworkDetailsScreen> {
  Timer? _timelineTimer;

  @override
  void initState() {
    super.initState();
    context.read<HomeworkCubit>().getHomeworkStudents(courseAssignmentId: widget.homework.id ?? '');
    _startTimelineTimer();
  }

  /// The banner's timeline bar is derived from wall-clock time, so it has to be
  /// refreshed while the screen stays open. Only ticks while the assignment
  /// window is still running — a finished one sits at 1.0 and needs no timer.
  void _startTimelineTimer() {
    if (widget.homework.progress >= 1.0) return;

    _timelineTimer = Timer.periodic(const Duration(minutes: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {});
      if (widget.homework.progress >= 1.0) timer.cancel();
    });
  }

  @override
  void dispose() {
    _timelineTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeworkCubit, HomeworkStates>(
      builder: (context, state) {
        final cubit = context.read<HomeworkCubit>();
        final detail = widget.homework;
        final studentsList = cubit.homeworkStudents;
        final isLoading = state is LoadingHomework;
        return Scaffold(
          appBar: InnerAppBar(
            title: detail.name ?? "",
            backGroundColor: whiteColor,
            backBt: true,
            actions: [
              Container(
                padding: EdgeInsets.symmetric(vertical: edge * 0.15, horizontal: edge * 0.4),
                decoration: BoxDecoration(
                  color: (detail.status == HomeworkStatus.sent) ? mainBlueColor : (detail.status == HomeworkStatus.scheduled ? mainOrangeColor : blue100),
                  borderRadius: BorderRadius.circular(radiusInput * 2.2),
                ),
                child: SubTitleText(
                  text: detail.status == HomeworkStatus.sent ? "sent".tr() : (detail.status == HomeworkStatus.scheduled ? "scheduled".tr() : "ready_to_send".tr()),
                  fontSize: 12,
                  color: (detail.status == HomeworkStatus.sent || detail.status == HomeworkStatus.scheduled) ? whiteColor : blue400,
                ),
              ),
              PressScale(
                onTap: () async {
                  String? result = await showHomeworkActionsBottomSheet(context, homeworkDetails: detail);
                  if (!context.mounted) return;
                  if (result == 'archive') {
                    bool success = await context.read<HomeworkCubit>().archiveHomework(detail);
                    if (success && context.mounted) {
                      context.pop(true);
                      NavigationService.navigatorKey.currentContext?.showSuccessToast("assignment_archived_successfully".tr());
                    }
                  } else if (result == 'restore') {
                    bool success = await context.read<HomeworkCubit>().restoreHomework(detail);
                    if (success && context.mounted) {
                      context.pop(true);
                      NavigationService.navigatorKey.currentContext?.showSuccessToast("assignment_restored_successfully".tr());
                    }
                  } else if (result == 'delete') {
                    bool success = await context.read<HomeworkCubit>().deleteHomework(detail);
                    if (success && context.mounted) {
                      context.pop(true);
                      NavigationService.navigatorKey.currentContext?.showSuccessToast("assignment_deleted_successfully".tr());
                    }
                  }
                },
                child: SvgPicture.asset(
                  Assets.svgsDottedMenu,
                  colorFilter: ColorFilter.mode(mainBlueColor, BlendMode.srcIn),
                ),
              ),
              SizedBox(width: edge),
            ],
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
                HomeworkBanner(detail: detail),
              Expanded(
                child: Skeletonizer(
                  enabled: isLoading,
                  child: ListView.separated(
                    separatorBuilder: (_, index) {
                      return SizedBox(height: edge * 0.4);
                    },
                    itemCount: isLoading ? 5 : (studentsList?.length ?? 0),
                    itemBuilder: (context, index) {
                      final student = isLoading
                          ? StudentHomeworkModel(studentName: "Loading...", trackerStatus: "new")
                          : studentsList![index];
                      return _buildStudentCard(student, index);
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Resolves the student's gender. The assignment-students endpoint omits it,
  /// so we fall back to the gender carried by the homework's studentAvatars
  /// (matched by student id). Unknown gender defaults to male.
  bool _isStudentMale(StudentHomeworkModel student) {
    var gender = student.gender;
    if (gender == null || gender.isEmpty) {
      final avatars = widget.homework.studentAvatars;
      if (avatars != null && student.studentId != null) {
        for (final a in avatars) {
          if (a.id == student.studentId || a.identityUserId == student.studentId) {
            gender = a.gender;
            break;
          }
        }
      }
    }
    return gender != GenderTypeEnum.female.name && gender != 'female';
  }

  Widget _buildStudentCard(StudentHomeworkModel student, int index) {
    return PressScale(
      onTap: () {
        if (student.type == StudentHomeworkType.solved) showViewStudentHomeworkBottomSheet(context, student);
      },
      child: Container(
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
                      student.studentImage ?? "",
                      isMale: _isStudentMale(student),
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
                  SubTitleText(text: _getStudentStatusText(student), fontSize: 14, color: blue600),
                ],
              ),
            ),
            _buildTrailing(student.type),
          ],
        ),
      ),
    );
  }

  String _getStudentStatusText(StudentHomeworkModel student) {
    switch (student.type ) {
      case StudentHomeworkType.solved:
        return "solved_at".tr(args: [student.formattedDate, student.formattedTime]);
      case StudentHomeworkType.read:
        return "read_at".tr(args: [student.formattedDate, student.formattedTime]);
      case StudentHomeworkType.unread:
        return "not_read".tr();
    }
  }

  Widget _buildTrailing(StudentHomeworkType type) {
    switch (type) {
      case StudentHomeworkType.solved:
        return SvgPicture.asset(Assets.svgsSolvedHomework);
      case StudentHomeworkType.read:
        return SvgPicture.asset(Assets.svgsReadedHomework);
      case StudentHomeworkType.unread:
        return SvgPicture.asset(Assets.svgsUnread);
    }
  }
}
