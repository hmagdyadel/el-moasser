import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/course_student_details_cubit.dart';
import '../../logic/course_student_details_states.dart';
import 'weekly_stats_chart_card.dart';

class StudentWeeklyStatsChart extends StatefulWidget {
  final String courseId;
  final String studentId;

  const StudentWeeklyStatsChart({super.key, required this.courseId, required this.studentId});

  @override
  State<StudentWeeklyStatsChart> createState() => _StudentWeeklyStatsChartState();
}

class _StudentWeeklyStatsChartState extends State<StudentWeeklyStatsChart> {
  int _selectedTabIndex = 0; // 0 for interaction, 1 for degrees
  late final cubit = context.read<CourseStudentDetailsCubit>();

  void _onTabChanged(int index) {
    if (_selectedTabIndex == index) return;
    setState(() {
      _selectedTabIndex = index;
    });
    final chartType = index == 0 ? 'interaction' : 'degrees';
    cubit.getStudentWeeklyStats(
      courseId: widget.courseId,
      chart: chartType,
      studentId: widget.studentId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CourseStudentDetailsCubit, CourseStudentDetailsStates>(
      buildWhen: (_, curr) => curr.maybeWhen(
        loading: () => true,
        success: (_) => true,
        error: (_) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        return WeeklyStatsChartCard(
          stats: cubit.weeklyStatsModel,
          isLoading: state.maybeWhen(loading: () => true, orElse: () => false),
          errorMsg: state.maybeWhen(error: (msg) => msg, orElse: () => null),
          selectedTabIndex: _selectedTabIndex,
          onTabChanged: _onTabChanged,
        );
      },
    );
  }
}
