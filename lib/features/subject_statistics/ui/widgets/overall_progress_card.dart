import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/material.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import 'progress_circle_with_emoji.dart';

/// Overall progress card with commitment percentage
class OverallProgressCard extends StatelessWidget {
  final int percentage;
  final bool isLoading;

  const OverallProgressCard({
    super.key,
    required this.percentage,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(edge * 0.8),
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
                  text: "study_plan_commitment".tr(),
                  color: mainBlueColor,
                  fontSize: 16,
                ),
                SizedBox(height: edge * 0.4),
                SubTitleText(
                  text: "study_plan_commitment_level".tr(),
                  color: blue800,
                  fontSize: 14,
                  align: TextAlign.start,
                ),
              ],
            ),
          ),
          ProgressCircleWithEmoji(percentage: percentage,isLoading: isLoading,),
        ],
      ),
    );
  }
}