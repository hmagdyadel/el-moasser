import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/animated_progress.dart';
import '../../../../core/theming/widgets/title_text.dart';

class CircularProgressIndicatorWidget extends StatelessWidget {
  final int percentage;

  const CircularProgressIndicatorWidget({
    super.key,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 53.w,
      height: 53.w,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 53.w,
            height: 53.w,
            child: AnimatedCircularProgress(
              value: percentage / 100,
              strokeWidth: 6,
              backgroundColor: blue200,
              color: mainBlueColor,
            ),
          ),
          // Counts up alongside the ring so the number and the sweep land
          // together.
          AnimatedCounter(
            value: percentage,
            builder: (context, value) => TitleText(
              text: "$value%",
              color: mainBlueColor,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}