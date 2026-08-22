import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../generated/assets.dart';
import 'progress_card.dart';

/// Grid layout displaying progress for different content types
class ProgressGrid extends StatelessWidget {
  final dynamic data;

  const ProgressGrid({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: ProgressCard(
                current: data?.videos.completed ?? 0,
                total: data?.videos.total ?? 0,
                title: "educational_video".tr(),
                icon: Assets.svgsVideo,
                primaryColor: mainBlueColor,
                backgroundColor: educationalContainer,
                progress: _calculateProgress(
                  data?.videos.completed,
                  data?.videos.total,
                ),
              ),
            ),
            SizedBox(width: edge * 0.4),
            Expanded(
              child: ProgressCard(
                current: data?.files.completed ?? 0,
                total: data?.files.total ?? 0,
                title: "files_and_summaries".tr(),
                icon: Assets.svgsPdf,
                primaryColor: mainOrangeColor,
                backgroundColor: filesContainer,
                progress: _calculateProgress(
                  data?.files.completed,
                  data?.files.total,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: edge * 0.5),
        Row(
          children: [
            Expanded(
              child: ProgressCard(
                current: data?.activities.completed ?? 0,
                total: data?.activities.total ?? 0,
                title: "interactive_activity".tr(),
                icon: Assets.svgsHtml5,
                primaryColor: mainGreenColor,
                backgroundColor: mainAquaColor,
                progress: _calculateProgress(
                  data?.activities.completed,
                  data?.activities.total,
                ),
              ),
            ),
            SizedBox(width: edge * 0.4),
            Expanded(
              child: ProgressCard(
                current: data?.assessments.completed ?? 0,
                total: data?.assessments.total ?? 0,
                title: "assessment_and_training".tr(),
                icon: Assets.svgsQuiz,
                primaryColor: mainRedColor,
                backgroundColor: trainingContainer,
                progress: _calculateProgress(
                  data?.assessments.completed,
                  data?.assessments.total,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// Calculates progress percentage with null safety
  double _calculateProgress(int? completed, int? total) {
    if (total == null || total == 0 || completed == null) {
      return 0.0;
    }
    return completed / total;
  }
}
