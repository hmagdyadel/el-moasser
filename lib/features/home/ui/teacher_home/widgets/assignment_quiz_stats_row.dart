import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/theming/managers/color_manager.dart';
import '../../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../../generated/assets.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../data/models/teacher_home_stats_model.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class AssignmentQuizStatsRow extends StatelessWidget {
  final StatsSummaryModel? assignments;
  final StatsSummaryModel? quizzes;

  const AssignmentQuizStatsRow({super.key, this.assignments, this.quizzes});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: edge),
      child: Row(
        children: [
          Expanded(
            child: PressScale(
              onTap: () {
                context.pushNamed(Routes.teacherQuizzesScreen);
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: edge * 0.35, vertical: edge * 0.8),
                decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInput)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        TitleText(text: "${quizzes?.total ?? 0}", color: blackColor, fontSize: 25),
                        SizedBox(width: edge * 0.25),
                        _buildChangeText(quizzes?.changePercent),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SubTitleText(text: "sent_quizzes".tr(), color: blue800, fontSize: 14),
                        Transform.rotate(
                          angle: !(context.locale.languageCode == "ar") ? 3.14 : 0,
                          child: SvgPicture.asset(Assets.svgsBigArrowLeft, width: 18, height: 18),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(width: edge * 0.4),
          Expanded(
            child: PressScale(
              onTap: () {
                context.pushNamed(Routes.teacherAssignmentsScreen);
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: edge * 0.6, vertical: edge * 0.8),
                decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInput)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        TitleText(text: "${assignments?.total ?? 0}", color: blackColor, fontSize: 25),
                        SizedBox(width: edge * 0.25),
                        _buildChangeText(assignments?.changePercent),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SubTitleText(text: "sent_assignments".tr(), color: blue800, fontSize: 14),
                        Transform.rotate(
                          angle: !(context.locale.languageCode == "ar") ? 3.14 : 0,
                          child: SvgPicture.asset(Assets.svgsBigArrowLeft, width: 18, height: 18),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChangeText(double? changePercent) {
    if (changePercent == null) {
      return SubTitleText(text: "weekly_change".tr(), color: mainRedColor, fontSize: 14);
    }
    
    final isPositive = changePercent >= 0;
    final color = isPositive ? mainGreenColor : mainRedColor;
    // For icon: if positive, arrow up. If negative, arrow down.
    final iconData = isPositive ? Icons.arrow_upward : Icons.arrow_downward;
    
    return Row(
      children: [
        Icon(iconData, color: color, size: 14),
        SizedBox(width: 2),
        SubTitleText(
          text: "${changePercent.abs()}%", 
          color: color, 
          fontSize: 14
        ),
      ],
    );
  }
}
