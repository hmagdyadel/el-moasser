import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/animated_progress.dart';

class ProgressCard extends StatelessWidget {
  final int current;
  final int total;
  final String title;
  final String icon;
  final Color primaryColor;
  final Color backgroundColor;
  final double progress;

  const ProgressCard({
    super.key,
    required this.current,
    required this.total,
    required this.title,
    required this.icon,
    required this.primaryColor,
    required this.backgroundColor,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(edge * 0.7),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(radiusInput),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildProgressNumbers(),
          SizedBox(height: edge * 0.3),
          _buildTitleWithIcon(),
          SizedBox(height: edge * 0.9),
          _buildProgressBar(),
        ],
      ),
    );
  }

  /// Builds the current/total numbers display
  Widget _buildProgressNumbers() {
    return Row(
      children: [
        // Tallies up while the bar below fills, the way a dashboard stat does.
        AnimatedCounter(
          value: current,
          builder: (context, value) => TitleText(
            text: "$value ",
            color: primaryColor,
            fontSize: 30,
          ),
        ),
        Flexible(
          child: TitleText(
            text: "from".tr(args: ['$total']),
            color: blue900,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  /// Builds the title with icon
  Widget _buildTitleWithIcon() {
    return Row(
      crossAxisAlignment: .center,
      children: [
        SvgPicture.asset(
          icon,
          width: 20.w,
          height: 20.h,
        ),
        SizedBox(width: edge * 0.2),
        Flexible(
          child: SubTitleText(
            text: title,
            color: blue800,
            fontSize: 14,
            align: TextAlign.start,
          ),
        ),
      ],
    );
  }

  /// Builds the linear progress bar
  Widget _buildProgressBar() {
    return AnimatedLinearProgress(
      value: progress,
      minHeight: 12,
      backgroundColor: blue100,
      color: primaryColor,
    );
  }
}