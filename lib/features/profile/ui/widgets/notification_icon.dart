import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/routing/routes.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class NotificationIcon extends StatelessWidget {
  final int? notificationCount;

  const NotificationIcon({super.key, this.notificationCount});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: edge,
        right: edge * 1.25,
        left: edge * 1.25,
      ),
      child: PressScale(
        onTap: () {
          context.pushNamed(Routes.notificationScreen);
        },
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // SvgPicture.asset(notificationIcon),
            if (notificationCount != null)
              Positioned(
                right: -6,
                top: -6,
                child: CircleAvatar(
                  radius: 10,
                  backgroundColor: mainRedColor,
                  child: Text(
                    '$notificationCount',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
