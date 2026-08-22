import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:app_settings/app_settings.dart' as device_settings;
import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/x_button.dart';

class NotificationSettingsBottomSheet extends StatelessWidget {
  final bool isCurrentlyEnabled;

  const NotificationSettingsBottomSheet({super.key,
    required this.isCurrentlyEnabled,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius * 1.5),
          topRight: Radius.circular(radius * 1.5),
        ),
        child: Container(
          padding: EdgeInsets.all(edge),
          color: whiteColor,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              XButton(onTap: () => context.pop()),
              SizedBox(height: edge * 0.4),
              TitleText(
                text: isCurrentlyEnabled
                    ? 'disable_notifications'.tr()
                    : 'enable_notifications'.tr(),
                color: isCurrentlyEnabled ? mainRedColor : mainBlueColor,
                fontSize: 24,
              ),
              SizedBox(height: edge * 0.7),
              SubTitleText(
                text: isCurrentlyEnabled
                    ? 'disable_notifications_desc'.tr()
                    : 'enable_notifications_desc'.tr(),
                fontSize: 16,
                color: blue800,
                align: TextAlign.start,
              ),
              SizedBox(height: edge * 1.5),
              Row(
                children: [
                  Expanded(
                    child: GoButton(
                      fun: () async {
                        context.pop();
                        await device_settings.AppSettings.openAppSettings(
                          type: device_settings.AppSettingsType.notification,
                        );
                      },
                      titleKey: 'go_to_settings'.tr(),
                      btColor: isCurrentlyEnabled ? mainRedColor : mainBlueColor,
                      textColor: whiteColor,
                    ),
                  ),
                  SizedBox(width: edge * 0.5),
                  Expanded(
                    child: GoButton(
                      fun: () => context.pop(),
                      titleKey: 'cancel'.tr(),
                      btColor: secBlueColor,
                      textColor: mainBlueColor,
                    ),
                  ),
                ],
              ),
              SizedBox(height: edge * 2),
            ],
          ),
        ),
      ),
    );
  }
}