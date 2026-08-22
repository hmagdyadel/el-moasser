import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/theming/widgets/safe_image_widget.dart';
import '../../../../generated/assets.dart';

class NotificationIconWidget extends StatelessWidget {
  final String iconPath;
  final double size;

  const NotificationIconWidget({
    required this.iconPath,
    this.size = 50,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (iconPath.isEmpty) {
      return SvgPicture.asset(
        Assets.svgsNotificationLogo,
        width: size * 0.48,
        height: size * 0.48,
      );
    }

    return SafeImageWidget(
      imageUrl: iconPath,
      width: size,
      height: size,
      fit: BoxFit.cover,
      fallbackWidget: SvgPicture.asset(
        Assets.svgsNotificationLogo,
        width: size * 0.48,
        height: size * 0.48,
      ),
    );
  }
}
