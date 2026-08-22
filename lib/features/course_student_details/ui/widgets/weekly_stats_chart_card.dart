import 'package:easy_localization/easy_localization.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../data/models/weekly_stats_model.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

/// Presentational weekly-stats card: interaction/grades toggle, a percentage
/// badge and a two-series weekly bar chart. It holds no data source of its own —
/// callers feed it [stats]/[isLoading]/[errorMsg] and handle [onTabChanged] —
/// so it is shared between the teacher student-details screen and the parent
/// child-subject "my class" tab.
class WeeklyStatsChartCard extends StatelessWidget {
  const WeeklyStatsChartCard({
    super.key,
    required this.stats,
    required this.isLoading,
    required this.errorMsg,
    required this.selectedTabIndex,
    required this.onTabChanged,
  });

  /// 0 = interaction, 1 = grades/degrees.
  final int selectedTabIndex;
  final WeeklyStatsModel? stats;
  final bool isLoading;
  final String? errorMsg;
  final ValueChanged<int> onTabChanged;

  @override
  Widget build(BuildContext context) {
    final percent = selectedTabIndex == 0
        ? (stats?.overallInteractionPercent?.toInt() ?? 0)
        : (stats?.overallScorePercent?.toInt() ?? 0);

    return Container(
      padding: EdgeInsets.all(edge),
      decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInner)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Toggle switch
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _toggle(text: "student_interaction".tr(), selected: selectedTabIndex == 0, onTap: () => onTabChanged(0)),
                  _toggle(text: "student_grades".tr(), selected: selectedTabIndex == 1, onTap: () => onTabChanged(1)),
                ],
              ),

              // Badge
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: const BoxDecoration(shape: BoxShape.circle, color: mainGreenColor),
                    child: Center(
                      child: Text(
                        "$percent%",
                        style: const TextStyle(color: whiteColor, fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ),
                  ),
                  const Positioned(
                    top: -10,
                    right: -10,
                    child: Text("😄", style: TextStyle(fontSize: 28)),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: edge * 1.5),

          _buildBody(),
        ],
      ),
    );
  }

  Widget _toggle({required String text, required bool selected, required VoidCallback onTap}) {
    return PressScale(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? teacherBlack : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: SubTitleText(text: text, color: selected ? whiteColor : blue400, fontSize: 12),
      ),
    );
  }

  Widget _buildBody() {
    if (isLoading && stats == null) {
      return Skeletonizer(
        enabled: true,
        child: _buildChart(
          WeeklyStatsModel(
            interactionChart: List.generate(
              4,
              (index) => InteractionChartModel(
                sentCount: 10,
                interactionCount: 5,
                weekStart: DateTime.now().subtract(Duration(days: index * 7)).toIso8601String(),
              ),
            ),
            degreesChart: List.generate(
              4,
              (index) => DegreesChartModel(
                sentMaxScore: 100,
                studentScore: 80,
                weekStart: DateTime.now().subtract(Duration(days: index * 7)).toIso8601String(),
              ),
            ),
          ),
        ),
      );
    }

    if (errorMsg != null) {
      return SizedBox(height: 200.h, child: Center(child: SubTitleText(text: errorMsg!)));
    }

    if (stats == null) {
      return SizedBox(height: 200.h, child: Center(child: SubTitleText(text: "no_data_available".tr())));
    }

    return _buildChart(stats!);
  }

  Widget _buildChart(WeeklyStatsModel stats) {
    if (selectedTabIndex == 0) {
      final interactionChart = stats.interactionChart ?? [];
      if (interactionChart.isEmpty) {
        return Container(
          height: 200.h,
          alignment: Alignment.center,
          child: SubTitleText(text: 'no_interactions_yet'.tr(), color: blue400, fontSize: 14),
        );
      }

      double maxY = 0;
      for (var e in interactionChart) {
        if (e.sentCount != null && e.sentCount! > maxY) maxY = e.sentCount!.toDouble();
        if (e.interactionCount != null && e.interactionCount! > maxY) maxY = e.interactionCount!.toDouble();
      }
      if (maxY == 0) maxY = 10;

      return _buildBarChart(
        maxY: maxY,
        itemCount: interactionChart.length,
        getDateLabel: (idx) => _dateLabel(interactionChart[idx].weekStart),
        getValue1: (idx) => interactionChart[idx].sentCount?.toDouble() ?? 0,
        getValue2: (idx) => interactionChart[idx].interactionCount?.toDouble() ?? 0,
        label1: "sent_activities".tr(),
        label2: "student_interaction".tr(),
      );
    } else {
      final degreesChart = stats.degreesChart ?? [];
      if (degreesChart.isEmpty) {
        return Container(
          height: 200.h,
          alignment: Alignment.center,
          child: SubTitleText(text: 'no_degrees_yet'.tr(), color: blue400, fontSize: 14),
        );
      }

      double maxY = 0;
      for (var e in degreesChart) {
        if (e.sentMaxScore != null && e.sentMaxScore! > maxY) maxY = e.sentMaxScore!.toDouble();
        if (e.studentScore != null && e.studentScore! > maxY) maxY = e.studentScore!.toDouble();
      }
      if (maxY == 0) maxY = 10;

      return _buildBarChart(
        maxY: maxY,
        itemCount: degreesChart.length,
        getDateLabel: (idx) => _dateLabel(degreesChart[idx].weekStart),
        getValue1: (idx) => degreesChart[idx].sentMaxScore?.toDouble() ?? 0,
        getValue2: (idx) => degreesChart[idx].studentScore?.toDouble() ?? 0,
        label1: "sent_activities".tr(),
        label2: "student_grades".tr(),
      );
    }
  }

  String _dateLabel(String? weekStart) {
    final start = weekStart != null ? DateTime.tryParse(weekStart) : null;
    if (start == null) return "";
    return "${start.day.toString().padLeft(2, '0')}/${start.month.toString().padLeft(2, '0')}";
  }

  Widget _buildBarChart({
    required double maxY,
    required int itemCount,
    required String Function(int) getDateLabel,
    required double Function(int) getValue1,
    required double Function(int) getValue2,
    required String label1,
    required String label2,
  }) {
    return Column(
      children: [
        SizedBox(
          height: 180.h,
          child: Skeleton.replace(
            child: BarChart(
              BarChartData(
                maxY: maxY + (maxY * 0.2),
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(
                  show: true,
                  border: const Border(
                    left: BorderSide(color: blue200, width: 1),
                    bottom: BorderSide(color: blue200, width: 1),
                  ),
                ),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 32,
                      interval: (maxY / 4).floorToDouble() > 0 ? (maxY / 4).floorToDouble() : 1.0,
                      getTitlesWidget: (value, _) {
                        if (value % 1 != 0 || value < 0 || value > maxY + (maxY * 0.2)) {
                          return const SizedBox.shrink();
                        }
                        return Padding(
                          padding: EdgeInsets.only(right: edge * 0.4),
                          child: SubTitleText(text: value.toInt().toString(), fontSize: 11, color: blue800),
                        );
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 28,
                      getTitlesWidget: (value, _) {
                        final idx = value.toInt();
                        if (idx < 0 || idx >= itemCount) return const SizedBox.shrink();
                        return Padding(
                          padding: EdgeInsets.only(top: edge * 0.3),
                          child: SubTitleText(text: getDateLabel(idx), fontSize: 10, color: blue800),
                        );
                      },
                    ),
                  ),
                ),
                barGroups: [
                  for (int i = 0; i < itemCount; i++)
                    BarChartGroupData(
                      x: i,
                      barsSpace: 4,
                      barRods: [
                        BarChartRodData(
                          toY: getValue1(i),
                          color: blueColor,
                          width: 6,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(2),
                            topRight: Radius.circular(2),
                          ),
                        ),
                        BarChartRodData(
                          toY: getValue2(i),
                          color: mainOrangeColor,
                          width: 6,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(2),
                            topRight: Radius.circular(2),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: edge * 0.8),
        Divider(color: blue100, height: 1),
        SizedBox(height: edge * 0.8),
        // Legend
        Row(
          children: [
            Container(width: 16, height: 16, decoration: BoxDecoration(shape: BoxShape.circle, color: blueColor)),
            SizedBox(width: edge * 0.3),
            SubTitleText(text: label1, fontSize: 12, color: blue600),
            SizedBox(width: edge * 0.75),
            Container(width: 16, height: 16, decoration: const BoxDecoration(shape: BoxShape.circle, color: mainOrangeColor)),
            SizedBox(width: edge * 0.3),
            SubTitleText(text: label2, fontSize: 12, color: blue600),
          ],
        ),
      ],
    );
  }
}
