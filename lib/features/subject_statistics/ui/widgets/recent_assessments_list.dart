import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/material.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import 'assessment_card.dart';

/// List of recent assessment results
class RecentAssessmentsList extends StatelessWidget {
  final List<dynamic> assessments;

  const RecentAssessmentsList({
    super.key,
    required this.assessments,
  });

  @override
  Widget build(BuildContext context) {
    if (assessments.isEmpty) {
      return _buildEmptyState();
    }

    return Column(
      children: assessments.map((assessment) {
        return Padding(
          padding: EdgeInsets.only(bottom: edge * 0.4),
          child: AssessmentCard(assessment: assessment),
        );
      }).toList(),
    );
  }

  /// Builds empty state when no assessments available
  Widget _buildEmptyState() {
    return Container(
      padding: EdgeInsets.all(edge * 0.9),
      decoration: BoxDecoration(
        color: blue50,
        borderRadius: BorderRadius.circular(radiusInput),
      ),
      child: Center(
        child: SubTitleText(
          text: "no_recent_assessments".tr(),
          color: blue800,
          fontSize: 14,
        ),
      ),
    );
  }
}