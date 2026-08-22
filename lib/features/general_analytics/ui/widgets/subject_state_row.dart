import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../data/models/general_analytics_response.dart';
import '../../../../core/theming/widgets/animated_progress.dart';

class SubjectStatsRow extends StatelessWidget {
  final AnalyticsSubject item;

  const SubjectStatsRow({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final int viewedLOs = item.viewedLOs ?? 0;
    final int totalLOs = item.totalLOs ?? 1;
    final num earnedDegree = item.earnedDegree ?? 0;
    final int maxDegree = item.maxDegree ?? 1;
    final num viewedPercentage = item.viewedPercentage ?? 0;
    final num gradePercentage = item.gradePercentage ?? 0;

    return Row(
      children: [
        Expanded(
          child: _StatCard(
            edge: edge,
            label: "ended_element".tr(),
            minDegree: viewedLOs,
            maxDegree: totalLOs,
            progressValue: (viewedPercentage / 100).clamp(0.0, 1.0).toDouble(),
            percentage: viewedPercentage.toDouble(),
          ),
        ),
        SizedBox(width: edge * 0.6),
        Expanded(
          child: _StatCard(
            edge: edge,
            label: "total_grades".tr(),
            minDegree: earnedDegree,
            maxDegree: maxDegree,
            progressValue: (gradePercentage / 100).clamp(0.0, 1.0).toDouble(),
            percentage: gradePercentage.toDouble(),
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final double edge;
  final String label;
  final num minDegree;
  final num maxDegree;
  final double progressValue;
  final double percentage;

  const _StatCard({
    required this.edge,
    required this.label,
    required this.minDegree,
    required this.maxDegree,
    required this.progressValue,
    required this.percentage,
  });

  Color _getProgressColor() {
    if (percentage < 50) return mainRedColor;
    if (percentage <= 85) return mainOrangeColor;
    return mainBlueColor;
  }

  @override
  Widget build(BuildContext context) {
    final color = _getProgressColor();

    return Container(
      padding: EdgeInsets.all(edge * 0.5),
      decoration: BoxDecoration(
        color: blackColor.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(edge * 0.4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SubTitleText(text: label),
          SizedBox(height: edge * 0.4),
          Row(
            children: [
              AnimatedCounter(
                value: minDegree,
                builder: (context, value) =>
                    TitleText(text: "$value ", color: color, fontSize: 30),
              ),
              Flexible(
                child: TitleText(
                  text: "from".tr(args: ['$maxDegree']),
                  color: blue900,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          SizedBox(height: edge * 0.2),
          AnimatedLinearProgress(
            value: progressValue,
            minHeight: 12,
            backgroundColor: blackColor.withValues(alpha: 0.1),
            color: color,
          ),
        ],
      ),
    );
  }
}