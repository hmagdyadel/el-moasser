import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/services/navigation_service.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../managers/color_manager.dart';
import 'press_scale.dart';

class XButton extends StatefulWidget {
  const XButton({
    super.key,
    required this.onTap,
    this.backgroundColor,
    this.iconColor,
    this.iconPath,
    this.size,
    this.padding,
    this.scale = 0.94,
    this.animationDuration = const Duration(milliseconds: 180),
    this.animationCurve = Curves.easeOutBack,
  });

  final VoidCallback onTap;
  final Color? backgroundColor;
  final Color? iconColor;
  final String? iconPath;
  final double? size;
  final double? padding;

  // Zoom animation
  final double scale;
  final Duration animationDuration;
  final Curve animationCurve;

  @override
  State<XButton> createState() => _XButtonState();
}

class _XButtonState extends State<XButton> {
  @override
  Widget build(BuildContext context) {
    final double shortestSide =
    ScreenUtil().screenWidth < ScreenUtil().screenHeight
        ? ScreenUtil().screenWidth
        : ScreenUtil().screenHeight;

    final bool isTablet = shortestSide > 600;
    final double buttonSize = widget.size ?? (isTablet ? 70 : 40);
    final double buttonPadding = widget.padding ?? (isTablet ? 16 : 10);

    return PressScale(
      onTap: widget.onTap,
      scale: widget.scale,
      duration: widget.animationDuration,
      curve: widget.animationCurve,
      child: Container(
          width: buttonSize,
          height: buttonSize,
          padding: EdgeInsets.all(buttonPadding),
          decoration: BoxDecoration(
            color: widget.backgroundColor ?? blue50,
            shape: BoxShape.circle,
          ),
          child: Transform.rotate(
            angle: (NavigationService.navigatorKey.currentContext?.locale.languageCode == "ar")
                ? 3.14
                : 0,
            child: SvgPicture.asset(
              widget.iconPath ?? Assets.svgsCloseIcon,
              colorFilter: ColorFilter.mode(
                widget.iconColor ?? mainBlueColor,
                BlendMode.srcIn,
              ),
            ),
          ),
      ),
    );
  }
}