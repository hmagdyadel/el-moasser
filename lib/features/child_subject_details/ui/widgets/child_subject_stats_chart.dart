import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../course_student_details/ui/widgets/weekly_stats_chart_card.dart';
import '../../logic/child_subject_class_cubit.dart';
import '../../logic/child_subject_details_states.dart';

class ChildSubjectStatsChart extends StatefulWidget {
  final String subjectId;

  const ChildSubjectStatsChart({super.key, required this.subjectId});

  @override
  State<ChildSubjectStatsChart> createState() => _ChildSubjectStatsChartState();
}

class _ChildSubjectStatsChartState extends State<ChildSubjectStatsChart> {
  int _selectedTabIndex = 0; // 0 for interaction, 1 for degrees
  late final cubit = context.read<ChildSubjectClassCubit>();

  void _onTabChanged(int index) {
    if (_selectedTabIndex == index) return;
    setState(() {
      _selectedTabIndex = index;
    });
    final chartType = index == 0 ? 'interaction' : 'degrees';
    cubit.changeChart(subjectId: widget.subjectId, chart: chartType);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChildSubjectClassCubit, ChildSubjectDetailsStates>(
      builder: (context, state) {
        return WeeklyStatsChartCard(
          stats: cubit.weeklyStatsModel,
          isLoading: state.maybeWhen(loading: () => true, orElse: () => false),
          errorMsg: state.maybeWhen(error: (message) => message, orElse: () => null),
          selectedTabIndex: _selectedTabIndex,
          onTabChanged: _onTabChanged,
        );
      },
    );
  }
}
