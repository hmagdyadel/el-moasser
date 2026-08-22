import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/material.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import 'circular_progress_indicator_widget.dart';

class AssessmentCard extends StatelessWidget {
  final dynamic assessment;

  const AssessmentCard({
    super.key,
    required this.assessment,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(edge * 0.9),
      decoration: BoxDecoration(
        color: blue50,
        borderRadius: BorderRadius.circular(radiusInput),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitleText(
                  text: assessment.name,
                  color: mainBlueColor,
                  fontSize: 16,
                ),
                SizedBox(height: edge * 0.6),
                SubTitleText(
                  text: _formatDate(assessment.date),
                ),
              ],
            ),
          ),
          SizedBox(width: edge * 0.5),
          CircularProgressIndicatorWidget(
            percentage: assessment.scorePercentage,
          ),
        ],
      ),
    );
  }

  /// Formats the date and time for display
  String _formatDate(DateTime date) {
    final dateFormat = DateFormat('dd/MM/yyyy');
    final timeFormat = DateFormat('hh:mm a');
    return "${dateFormat.format(date)} • ${timeFormat.format(date)}";
  }
}