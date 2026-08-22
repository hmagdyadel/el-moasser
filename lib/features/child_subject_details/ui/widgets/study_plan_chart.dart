import 'package:easy_localization/easy_localization.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';

// ─────────────────────────────────────────────
// Data model
// ─────────────────────────────────────────────

class StudyPlanChartModel {
  final DateTime date;
  final double? planValue;
  final double? progressValue;
  final bool isCurrentPeriod;
  final String xAxisLabel;

  const StudyPlanChartModel({
    required this.date,
    this.planValue,
    this.progressValue,
    this.isCurrentPeriod = false,
    this.xAxisLabel = '',
  });
}


class StudyPlanChartContainer extends StatelessWidget {
  final List<StudyPlanChartModel> data;
  final double maxY;


  const StudyPlanChartContainer({
    super.key,
    required this.data,
    this.maxY = 12,

  });



  int _todayIndex(List<StudyPlanChartModel> resolved) {
    for (int i = 0; i < resolved.length; i++) {
      if (resolved[i].isCurrentPeriod) return i;
    }
    final now = DateTime.now();
    int idx = 0;
    for (int i = 0; i < resolved.length; i++) {
      if (!resolved[i].date.isAfter(now)) idx = i;
    }
    return idx;
  }

  @override
  Widget build(BuildContext context) {


    // Empty state — no dummy fallback
    if (data.isEmpty) {
      return Container(
        height: 200.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: blue50,
          borderRadius: BorderRadius.circular(radiusInner),
        ),
        child: SubTitleText(
          text: 'study_plan_not_found'.tr(),
          color: blue400,
          fontSize: 14,
        ),
      );
    }

    final resolved = data;
    final todayIdx = _todayIndex(resolved);

    final planSpots = <FlSpot>[
      for (int i = 0; i < resolved.length; i++)
        if (resolved[i].planValue != null)
          FlSpot(i.toDouble(), resolved[i].planValue!),
    ];

    final progressSpots = <FlSpot>[
      for (int i = 0; i < resolved.length; i++)
        if (resolved[i].progressValue != null)
          FlSpot(i.toDouble(), resolved[i].progressValue!),
    ];

    return Container(
      padding: EdgeInsets.only(
        right: edge,
        top: edge * 1.8,
        bottom: edge * 0.5,
        left: edge * 0.2,
      ),
      height: 200.h,
      decoration: BoxDecoration(
        color: blue50,
        borderRadius: BorderRadius.circular(radiusInner),
      ),
      child: LineChart(
        LineChartData(
          minX: 0,
          maxX: (resolved.length - 1).toDouble() + 0.3,
          minY: 0,
          maxY: maxY,
          clipData: const FlClipData.all(),
          extraLinesData: ExtraLinesData(
            verticalLines: [
              VerticalLine(
                x: todayIdx.toDouble(),
                color: blue200,
                strokeWidth: 1,
                dashArray: [4, 4],
                label: VerticalLineLabel(
                  show: todayIdx > 0,
                  alignment: Alignment.topCenter,
                  padding: const EdgeInsets.only(bottom: 4),
                  style: TextStyle(
                    fontSize: 11,
                    color: blue600,
                    fontWeight: FontWeight.w400,
                  ),
                  labelResolver: (_) => 'اليوم',
                ),
              ),
            ],
          ),
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(
            show: true,
            border: Border(
              left: BorderSide(color: blue200, width: 1),
              bottom: BorderSide(color: blue200, width: 1),
            ),
          ),
          lineTouchData: const LineTouchData(enabled: false),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 32,
                interval: (maxY / 4).floorToDouble() > 0 ? (maxY / 4).floorToDouble() : 1.0,
                getTitlesWidget: (value, _) {
                  if (value % 1 != 0 || value < 0 || value > maxY) return const SizedBox.shrink();
                  return Padding(
                    padding: EdgeInsets.only(right: edge * 0.4),
                    child: SubTitleText(text: value.toInt().toString(), fontSize: 11, color: blue400),
                  );
                },
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                reservedSize: 28,
                getTitlesWidget: (value, _) {
                  // Skip non-integer values (caused by maxX overflow)
                  if (value != value.roundToDouble()) return const SizedBox.shrink();
                  final idx = value.toInt();
                  if (idx < 0 || idx >= resolved.length) return const SizedBox.shrink();
                  final label = resolved[idx].xAxisLabel;
                  if (label.isEmpty) return const SizedBox.shrink();
                  return Padding(
                    padding: EdgeInsets.only(top: edge * 0.3),
                    child: SubTitleText(text: label, fontSize: 10, color: blue400),
                  );
                },
              ),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: planSpots,
              isCurved: true,
              curveSmoothness: 0.35,
              color: mainBlueColor,
              barWidth: 2,
              isStrokeCapRound: true,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, _, barData, index) {
                  final isLast = index == planSpots.length - 1;
                  return FlDotCirclePainter(
                    radius: isLast ? 5 : 0,
                    color: isLast ? mainBlueColor : Colors.transparent,
                    strokeWidth: 0,
                    strokeColor: Colors.transparent,
                  );
                },
              ),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [mainBlueColor.withAlpha(60), Colors.transparent],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            LineChartBarData(
              spots: progressSpots,
              isCurved: true,
              curveSmoothness: 0.35,
              color: mainOrangeColor,
              barWidth: 2,
              isStrokeCapRound: true,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, _, barData, index) {
                  final resolvedIndex = progressSpots[index].x.toInt();
                  final isToday = resolvedIndex == todayIdx;
                  return FlDotCirclePainter(
                    radius: isToday ? 5 : 0,
                    color: isToday ? mainOrangeColor : Colors.transparent,
                    strokeWidth: 0,
                    strokeColor: Colors.transparent,
                  );
                },
              ),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [mainOrangeColor.withAlpha(50), Colors.transparent],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
