import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/features/quiz/logic/quiz_cubit.dart';
import 'package:el_moasser_app/features/teacher_channel/logic/channel_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/dependency_injection.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/learn_object_and_points_handle/claim_point_listener.dart';
import '../../../teacher_course_details/ui/widget/teacher_tab_bar.dart';
import '../../data/models/student_course_model.dart';
import '../../logic/student_assignments_cubit.dart';
import '../../logic/student_assignments_state.dart';
import '../widgets/student_assignments_tab.dart';
import '../widgets/student_course_header.dart';
import '../widgets/student_exam_tab.dart';
import '../widgets/student_posts_tab.dart';

class StudentCourseDetailsScreen extends StatefulWidget {
  const StudentCourseDetailsScreen({super.key, required this.course, this.isArchived = false});

  final StudentCourseModel course;
  final bool isArchived;

  @override
  State<StudentCourseDetailsScreen> createState() => _StudentCourseDetailsScreenState();
}

class _StudentCourseDetailsScreenState extends State<StudentCourseDetailsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  static const _tabs = ["posts", "assignments", "quizzes"];

  late final quizCubit=context.read<QuizCubit>();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this, animationDuration: Duration.zero);
    quizCubit.getStudentQuizzesForCourse(widget.course.id??"");
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<StudentAssignmentsCubit>()..getStudentAssignments(widget.course.id ?? ''),
      child: Builder(
        builder: (context) {
          final postsCount = context.watch<ChannelCubit>().totalCount;
          final assignmentsState = context.watch<StudentAssignmentsCubit>().state;
          final assignmentsCount = assignmentsState.maybeWhen(
            success: (data) => data.length,
            orElse: () => 0,
          );

          return Scaffold(
            appBar: AppBar(backgroundColor: whiteColor, leading: const SizedBox.shrink(), toolbarHeight: 0),
            body: Stack(
              children: [
                RefreshIndicator(
                  backgroundColor: whiteColor,
                  color: mainBlueColor,
                  notificationPredicate: (n) => n.metrics.axis == Axis.vertical,
                  onRefresh: () => _refreshCurrentTab(context),
                  child: NestedScrollView(
                  headerSliverBuilder: (context, innerBoxIsScrolled) => [
                    StudentCourseHeader(course: widget.course, isArchived: widget.isArchived),
                    SliverPersistentHeader(
                      pinned: true,
                      delegate: TeacherTabBarDelegate(
                        tabs: _tabs.map((t) => t.tr()).toList(),
                        controller: _tabController,
                        badgeCounts: [
                          postsCount,
                          assignmentsCount,
                          quizCubit.courseExamResponse?.totalCount??0
                        ],
                      ),
                    ),
                  ],
                  body: TabBarView(
                    controller: _tabController,
                    children: [
                      StudentPostsTab(course: widget.course),
                      const StudentAssignmentsTab(),
                      StudentExamsTab(course: widget.course,)
                    ],
                  ),
                ),
                ),

                ClaimPointListener(
                  refreshFun: () =>
                      quizCubit.getStudentQuizzesForCourse(widget.course.id ?? ""),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  /// Refetches only what the visible tab shows, like the teacher's course
  /// details screen does. [context] must come from below the BlocProvider that
  /// creates the assignments cubit.
  Future<void> _refreshCurrentTab(BuildContext context) async {
    switch (_tabController.index) {
      case 0: // posts / channel
        final channelId = widget.course.channel?.id;
        if (channelId == null) return;
        await context.read<ChannelCubit>().getChannelMessages(channelId: channelId);
        break;
      case 1: // assignments
        await context
            .read<StudentAssignmentsCubit>()
            .getStudentAssignments(widget.course.id ?? '');
        break;
      case 2: // quizzes
        await quizCubit.getStudentQuizzesForCourse(widget.course.id ?? '');
        break;
      default:
        break;
    }
  }
}
