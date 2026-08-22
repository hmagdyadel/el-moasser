import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class CircleNavButton extends StatelessWidget {
  final bool isTablet;
  final VoidCallback onTap;
  final double angle;

  const CircleNavButton({
    super.key,
    required this.isTablet,
    required this.onTap,
    required this.angle,
  });

  @override
  Widget build(BuildContext context) {
    final size = isTablet ? 70.0 : 40.0;
    final padding = isTablet ? 16.0 : 13.0;

    return PressScale(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        padding: EdgeInsets.all(padding),
        decoration:  BoxDecoration(
          color: secBlueColor,
          shape: BoxShape.circle,
        ),
        child: Transform.rotate(
          angle: angle,
          child: SvgPicture.asset(
            Assets.svgsArrowLeft,
            colorFilter:  ColorFilter.mode(mainBlueColor, BlendMode.srcIn),
          ),
        ),
      ),
    );
  }
}
