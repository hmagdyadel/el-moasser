import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:el_moasser_app/features/teacher_channel/logic/channel_cubit.dart';

import '../../../../core/di/dependency_injection.dart';

import 'package:el_moasser_app/features/teacher_exam/logic/exams_list/exams_state.dart';

import '../../logic/course_students/course_students_cubit.dart';
import '../../logic/course_students/course_students_state.dart';

import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../teacher_channel/ui/channel_tab.dart';
import '../../../teacher_courses/data/models/teacher_courses.dart';
import '../../../teacher_exam/logic/exams_list/exams_cubit.dart';
import '../../../teacher_exam/ui/exams_list_tab.dart';
import '../../../teacher_homework/logic/homework_cubit.dart';
import '../../../teacher_homework/logic/homework_states.dart';
import '../../../teacher_homework/ui/t_homework_list.dart';
import '../widget/students_tab.dart';
import '../widget/teacher_course_header.dart';
import '../widget/teacher_tab_bar.dart';

class TeacherCourseDetailsScreen extends StatefulWidget {
  const TeacherCourseDetailsScreen({super.key, required this.teacherCourses});
  final TeacherCoursesModel teacherCourses;

  @override
  State<TeacherCourseDetailsScreen> createState() => _TeacherCourseDetailsScreenState();
}

class _TeacherCourseDetailsScreenState extends State<TeacherCourseDetailsScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late TeacherCoursesModel _course;

  static const _tabs = ["students","posts","assignments", "quizzes",  ];

  @override
  void initState() {
    super.initState();
    _course = widget.teacherCourses;
    _tabController = TabController(length: _tabs.length, vsync: this, initialIndex: 0, animationDuration: Duration.zero);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<HomeworkCubit>()..getHomeworkList(courseId: _course.id ?? '')),
        BlocProvider(create: (_) => getIt<ExamsCubit>()..getAllExams(courseId: _course.id ?? '')),
        BlocProvider(create: (_) => getIt<CourseStudentsCubit>()..getCourseStudents(_course.id ?? '')),
      ],
      child: Builder(
        builder: (context) {
          final studentsState = context.watch<CourseStudentsCubit>().state;
          final studentsCount = studentsState.maybeWhen(
            success: (data) => data.totalStudents ?? data.students?.length ?? 0,
            orElse: () => _course.studentList?.length ?? 0,
          );

          final postsCount = context.watch<ChannelCubit>().totalCount;

          final homeworkCubit = context.watch<HomeworkCubit>();
          final assignmentsCount = homeworkCubit.state.maybeWhen(
            success: (data) => homeworkCubit.homeworkList.where((h) => h.isArchived != true).length,
            orElse: () => 0,
          );

          final examsState = context.watch<ExamsCubit>().state;
          final quizzesCount = examsState.maybeWhen(
            success: (data) => data is List ? data.length : 0,
            orElse: () => 0,
          );

          return PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, result) {
              if (didPop) return;
              context.pop(_course);
            },
            child: Scaffold(
              appBar: AppBar(backgroundColor: whiteColor, leading: SizedBox.shrink(), toolbarHeight: 0),
              body: RefreshIndicator(
                // The tab lists sit inside the NestedScrollView's body, so their
                // overscroll arrives with depth > 0 and the default predicate
                // (depth == 0) drops it. Accept any depth, but only vertical —
                // the TabBarView's horizontal PageView must not trigger a
                // refresh when swiping between tabs.
                notificationPredicate: (n) => n.metrics.axis == Axis.vertical,
                onRefresh: () => _refreshCurrentTab(context),
                child: NestedScrollView(
                // headerSliverBuilder
                headerSliverBuilder: (context, innerBoxIsScrolled) => [
                  TeacherCourseHeader(
                    teacherCourse: _course,
                    onCourseUpdated: (updated) {
                      setState(() {
                        _course = updated;
                      });
                    },
                  ),
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: TeacherTabBarDelegate(
                      tabs: _tabs.map((t) => t.tr()).toList(),
                      controller: _tabController,
                      badgeCounts: [studentsCount, postsCount, assignmentsCount, quizzesCount],
                    ),
                  ),
                ],

                // ── Body: TabBarView fills remaining height exactly ────────
                body: TabBarView(
                  controller: _tabController,
                  children: [
                    StudentsTab(course: _course), // tab 0
                    ChannelTab(totalCourseCount: widget.teacherCourses.studentList?.length ?? 0, channel: widget.teacherCourses.channel!),

                    TeacherHomeworkList(courseId: _course.id ?? '', teacherCourse: _course),
                    ExamTab(course:widget.teacherCourses ,)
                  ],
                ),

              ),
            ),
          ));

        },
      ),
    );
  }

  /// Pull-to-refresh refreshes only the data of the tab the user is currently
  /// viewing.
  Future<void> _refreshCurrentTab(BuildContext context) async {
    switch (_tabController.index) {
      case 0: // students
        await context
            .read<CourseStudentsCubit>()
            .getCourseStudents(_course.id ?? '');
        break;
      case 1: // posts / channel
        await context
            .read<ChannelCubit>()
            .getChannelMessages(channelId: _course.channel?.id ?? '');
        break;
      case 2: // assignments
        await context
            .read<HomeworkCubit>()
            .getHomeworkList(courseId: _course.id ?? '');
        break;
      case 3: // quizzes
        await context.read<ExamsCubit>().getAllExams(courseId: _course.id ?? '');
        break;
      default:
        break;
    }
  }
}
