
import 'package:easy_localization/easy_localization.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/constants/string_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../data/models/quiz_submit_response_model.dart';

class ChartContainer extends StatelessWidget {
  final List<PreviousSolveAttemptsModel> previousSolveAttemptsModel;
  final int maxGrade;

  const ChartContainer({super.key, required this.previousSolveAttemptsModel,  required this.maxGrade});

  @override
  Widget build(BuildContext context) {
    // Return empty container if no data
    if (previousSolveAttemptsModel.isEmpty) {
      return Container(
        width: double.infinity,
        height: 100.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: blue50,
          borderRadius: BorderRadius.circular(radiusInner),
        ),
        child: SubTitleText(text: "no_assessment_history".tr()),
      );
    }

    // Create spots from actual data
    List<FlSpot> allSpots = [];
    for (int i = 0; i < previousSolveAttemptsModel.length; i++) {
      final grade = previousSolveAttemptsModel[i].userDegree?.toDouble() ?? 0.0;
      allSpots.add(FlSpot(i.toDouble(), grade));
    }

    // Create indicators list based on actual data length
    List<int> indicators = List.generate(allSpots.length, (index) => index);

    // The Y-axis spans the full possible grade (e.g. 100) so a score is shown
    // relative to the total — a 50/100 sits halfway instead of being stretched
    // to fill the chart (which made it look like a full mark). Fall back to the
    // highest attempt only when no total grade is provided.
    double minYVal = 0;

    double highestAttempt = 0;
    for (final attempt in previousSolveAttemptsModel) {
      final deg = attempt.userDegree?.toDouble() ?? 0.0;
      if (deg > highestAttempt) highestAttempt = deg;
    }

    double maxYVal = maxGrade > 0 ? maxGrade.toDouble() : 10;

    if (maxGrade <= 0 && previousSolveAttemptsModel.isNotEmpty) {
      maxYVal = highestAttempt > 0 ? highestAttempt : 10;
    }

    // A score can come back higher than the stated total when maxDegree is
    // missing or stale. Anything above maxY is drawn outside the plot area —
    // i.e. over the sheet's description — so widen the axis to contain it.
    if (highestAttempt > maxYVal) {
      maxYVal = highestAttempt;
    }

    double calculatedInterval = (maxYVal - minYVal) / 5;
    calculatedInterval = calculatedInterval.ceilToDouble();
    if (calculatedInterval < 1) {
      calculatedInterval = 1;
    }

    // Every point carries a value tooltip drawn directly above it, so a point at
    // maxY has nowhere inside the chart to put its label and fl_chart paints it
    // past the top edge. Headroom keeps the topmost label within the plot area.
    // Axis labels still stop at maxYVal, so the scale itself reads unchanged.
    final double chartMaxY = maxYVal + (maxYVal - minYVal) * 0.22;

    final lineBarsData = [
      LineChartBarData(
        showingIndicators: indicators,
        spots: allSpots,
        isCurved: true,
        barWidth: 1,
        dotData: const FlDotData(show: true),
      ),
    ];

    return Container(
      // Top padding trimmed from edge * 1.5: the axis labels added below need
      // that vertical budget, and the tallest call site clamps this card to a
      // fixed 190px regardless of the height set here.
      padding: EdgeInsets.only(right: edge * 0.5, top: edge * 0.4, bottom: edge * 0.4),
      height: 200.h,
      // Backstop: the headroom above should keep every label inside, but the
      // chart paints without clipping, so anything unexpected would land on the
      // description text sitting above this card rather than being contained.
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: blue50,
        borderRadius: BorderRadius.circular(radiusInner),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Names the vertical scale. Sits above the Y axis line on the left side
          // (fl_chart paints leftTitles on the left regardless of LTR/RTL).
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.only(left: edge * 0.5),
              child: SubTitleText(
                text: "degree".tr(),
                fontSize: 10,
                color: blue600,
                align: TextAlign.start,
              ),
            ),
          ),
          Expanded(
            child: LineChart(
        LineChartData(
          showingTooltipIndicators: indicators.map((index) {
            return ShowingTooltipIndicators([
              LineBarSpot(
                lineBarsData[0],
                lineBarsData.indexOf(lineBarsData[0]),
                lineBarsData[0].spots[index],
              ),
            ]);
          }).toList(),
          lineTouchData: LineTouchData(
            enabled: false,
            touchTooltipData: LineTouchTooltipData(
              getTooltipColor: (touchedSpot) => Colors.transparent,
              tooltipBorder: BorderSide.none,
              tooltipMargin: 0,
              getTooltipItems: (List<LineBarSpot> touchedBarSpots) {
                return touchedBarSpots.map((barSpot) {
                  bool isLastSpot = barSpot.spotIndex == allSpots.length - 1;
                  return LineTooltipItem(
                    '${barSpot.y.toInt()}',
                    TextStyle(
                      color: isLastSpot  ? mainOrangeColor : blue600,
                      fontWeight: isLastSpot ? FontWeight.w700 : FontWeight.w400,
                      fontSize: isLastSpot ? 16 : 12,
                    ),
                  );
                }).toList();
              },
            ),
            getTouchedSpotIndicator: (LineChartBarData barData, List<int> spotIndexes) {
              return spotIndexes.map((spotIndex) {
                return TouchedSpotIndicatorData(
                  FlLine(
                    color: Colors.transparent,
                    strokeWidth: 1,
                    dashArray: [3, 3],
                  ),
                  FlDotData(
                    show: true,
                    getDotPainter: (spot, percent, barData, index) {
                      bool isLastSpot = index == allSpots.length - 1;
                      return FlDotCirclePainter(
                        radius: 4,
                        color: isLastSpot  ? mainOrangeColor : mainBlueColor,
                        strokeWidth: 2,
                        strokeColor: Colors.white,
                      );
                    },
                  ),
                );
              }).toList();
            },
          ),
          minY: minYVal,
          maxY: chartMaxY,
          gridData: FlGridData(show: false),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: calculatedInterval,
                reservedSize: 35,
                getTitlesWidget: (value, meta) {
                  // To avoid UI overlap between the highest Y-axis label and a top score tooltip,
                  // we skip drawing a label if it's too close to the max value (unless it's 0).
                  bool isTooCloseToMax = (value != minYVal) && ((maxYVal - value) <= (calculatedInterval * 0.6));
                  
                  if (value % 1 == 0 && value >= minYVal && value <= maxYVal && !isTooCloseToMax) {
                    return Padding(
                      padding: EdgeInsets.only(right: edge / 2),
                      child: SubTitleText(
                        text: value.toInt().toString(),
                        fontSize: 12,
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                reservedSize: 36,
                getTitlesWidget: (value, _) {
                  int index = value.toInt();

                  if (index >= 0 && index < previousSolveAttemptsModel.length) {
                    final dateString = previousSolveAttemptsModel[index].solvedAt ?? "";
                    String formattedDate = "";

                    try {
                      DateTime dateTime = DateTime.parse(dateString);
                      formattedDate = DateFormat('d/M').format(dateTime);
                    } catch (e) {
                      formattedDate = "N/A";
                    }

                    return Padding(
                      padding: const EdgeInsets.only(top: 1),
                      child: RotatedBox(
                        quarterTurns: 1,
                        child: Text(
                          formattedDate,
                          style: TextStyle(
                            fontSize: 10,
                            fontStyle: FontStyle.italic,
                            color: blue800,
                            fontFamily: fontName,
                          ),
                        ),
                      ),
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
            ),
            topTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 36,
                interval: calculatedInterval,
                getTitlesWidget: (value, meta) {
                  // Places "date" beside the end of the X-axis line (at minYVal)
                  if ((value - minYVal).abs() < 0.001) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 4),
                      child: Text(
                        "date".tr(),
                        style: TextStyle(
                          fontSize: 10,
                          color: blue600,
                          fontFamily: fontName,
                        ),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ),
          borderData: FlBorderData(
            show: true,
            border: Border(
              left: BorderSide(color: blue200, width: 1),
              bottom: BorderSide(color: blue200, width: 1),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: allSpots,
              isCurved: false,
              showingIndicators: indicators,
              barWidth: 1,
              color: mainBlueColor,
              dotData: FlDotData(show: true),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [mainBlueColor.withAlpha(102), Colors.transparent],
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

