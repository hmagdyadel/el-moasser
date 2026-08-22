
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../../../core/theming/widgets/animated_progress.dart';

class ProgressCircleWithEmoji extends StatelessWidget {
  final int percentage;
  final bool isLoading;

  const ProgressCircleWithEmoji({
    super.key,
    required this.percentage,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Container(
          width: 80,
          height: 80,
          decoration:  BoxDecoration(
            color:   percentage<50?mainRedColor:
            percentage<85?mainOrangeColor:
            mainGreenColor,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.bottomCenter,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const SubTitleText(
                    text: "%",
                    color: whiteColor,
                    fontSize: 20,
                  ),
                  // Only the number animates: the circle's colour is chosen
                  // from the final percentage, so counting it up too would make
                  // the background flicker through red and orange on the way.
                  AnimatedCounter(
                    value: percentage,
                    builder: (context, value) => TitleText(
                      text: "$value",
                      color: whiteColor,
                      fontSize: 30,
                    ),
                  ),
                ],
              ),
              SizedBox(height: edge * 0.5),
            ],
          ),
        ),
        if(!isLoading)
        Positioned(
          top: -19,
          left: -10,
          child: SvgPicture.asset(
           percentage<50? Assets.svgsLowEmoji:
           percentage<85?Assets.svgsMidEmoji:
           Assets.svgsHighEmoji
            ,
            width: 50,
            height: 50,
          ),
        ),
      ],
    );
  }
}