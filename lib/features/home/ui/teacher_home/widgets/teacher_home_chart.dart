import 'package:easy_localization/easy_localization.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/dimensions_constants.dart';
import '../../../../../core/theming/managers/color_manager.dart';
import '../../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import '../../../data/models/teacher_home_stats_model.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class TeacherHomeChart extends StatefulWidget {
  final List<WeeklyStatModel> weeks;

  const TeacherHomeChart({super.key, required this.weeks});

  @override
  State<TeacherHomeChart> createState() => _TeacherHomeChartState();
}

class _TeacherHomeChartState extends State<TeacherHomeChart> {
  int _selectedTabIndex = 0;

  void _onTabChanged(int index) {
    setState(() {
      _selectedTabIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.weeks.isEmpty) {
      return Container(
        height: 200.h,
        alignment: Alignment.center,
        child: SubTitleText(text: 'no_data_available'.tr(), color: blue400, fontSize: 14),
      );
    }

    double maxY = 0;
    for (var w in widget.weeks) {
      if (w.assignmentCount != null && w.assignmentCount! > maxY) maxY = w.assignmentCount!.toDouble();
      if (w.quizCount != null && w.quizCount! > maxY) maxY = w.quizCount!.toDouble();
    }
    if (maxY == 0) maxY = 10;
    
    final chartWeeks = widget.weeks;

    return Container(
      padding: EdgeInsets.all(edge),
      margin: EdgeInsets.symmetric(horizontal: edge),
      decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInner)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              PressScale(
                onTap: () => _onTabChanged(0),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: _selectedTabIndex == 0 ? teacherBlack : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: _selectedTabIndex == 0
                      ? TitleText(
                          text: "sent_quizzes".tr(),
                          color: whiteColor,
                          fontSize: 12,
                        )
                      : SubTitleText(
                          text: "sent_quizzes".tr(),
                          color: blue400,
                          fontSize: 12,
                        ),
                ),
              ),
              PressScale(
                onTap: () => _onTabChanged(1),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: _selectedTabIndex == 1 ? teacherBlack : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: _selectedTabIndex == 1
                      ? TitleText(
                          text: "sent_assignments".tr(),
                          color: whiteColor,
                          fontSize: 12,
                        )
                      : SubTitleText(
                          text: "sent_assignments".tr(),
                          color: blue400,
                          fontSize: 12,
                        ),
                ),
              ),
            ],
          ),
          SizedBox(height: edge),
          SizedBox(
            height: 180.h,
            child: LineChart(
              LineChartData(
                maxY: maxY + (maxY * 0.2),
                minY: 0,
                gridData: const FlGridData(show: false),
                lineTouchData: LineTouchData(
                  touchTooltipData: LineTouchTooltipData(
                    // Highlight the tooltip with the color assigned to the selected status.
                    getTooltipColor: (touchedSpot) =>  blueColor,
                    tooltipBorderRadius: BorderRadius.circular(8),
                    tooltipPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    tooltipBorder: BorderSide.none,
                    getTooltipItems: (touchedBarSpots) => touchedBarSpots
                        .map(
                          (barSpot) => LineTooltipItem(
                            barSpot.y.toInt().toString(),
                            const TextStyle(color: whiteColor, fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                        )
                        .toList(),
                  ),
                ),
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
                          padding: const EdgeInsets.only(right: 4.0),
                          child: Text(
                            value.toInt().toString(),
                            style: const TextStyle(color: blue400, fontSize: 10),
                            textAlign: TextAlign.right,
                          ),
                        );
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, _) {
                        final idx = value.toInt();
                        if (idx < 0 || idx >= chartWeeks.length) return const SizedBox.shrink();
                        final start = chartWeeks[idx].weekStart != null
                            ? DateTime.tryParse(chartWeeks[idx].weekStart!)
                            : null;
                        if (start == null) return const SizedBox.shrink();
                        
                        final dateStr = "${start.day.toString().padLeft(2, '0')}/${start.month.toString().padLeft(2, '0')}";
                        return Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Text(
                            dateStr,
                            style: const TextStyle(color: blue400, fontSize: 10),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                lineBarsData: [
                  if (_selectedTabIndex == 0)
                    // Assignments Line
                    LineChartBarData(
                      spots: List.generate(
                        chartWeeks.length,
                        (index) => FlSpot(index.toDouble(), chartWeeks[index].quizCount?.toDouble() ?? 0),
                      ),
                      isCurved: true,
                      preventCurveOverShooting: true,
                      color: blueColor,
                      barWidth: 3,
                      isStrokeCapRound: true,
                      dotData: const FlDotData(show: true),
                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          colors: [blueColor.withAlpha(60), Colors.transparent],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  if (_selectedTabIndex == 1)
                    // Quizzes Line
                    LineChartBarData(
                      spots: List.generate(
                        chartWeeks.length,
                        (index) => FlSpot(index.toDouble(), chartWeeks[index].assignmentCount?.toDouble() ?? 0),
                      ),
                      isCurved: true,
                      preventCurveOverShooting: true,
                      color: blueColor,
                      barWidth: 3,
                      isStrokeCapRound: true,
                      dotData: const FlDotData(show: true),
                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          colors: [blueColor.withAlpha(60), Colors.transparent],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
