import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';


class ExitAppHandler {
  static bool _isShowingDialog = false;

  static Future<void> onPopInvoked(
    BuildContext context,
    bool didPop,
    dynamic result,
  ) async {
    if (didPop) return;
    if (_isShowingDialog) return;

    _isShowingDialog = true;
    try {
      final shouldPop = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PressScale(
                onTap: () => Navigator.of(context).pop(),
                child: SvgPicture.asset(
                  Assets.svgsCloseIcon,
                  height: 18,
                  width: 18,
                ),
              ),
              SizedBox(height: edge * 0.8),
              TitleText(
                text: "exit_app".tr(),
                align: TextAlign.start,
                fontSize: 24,
                color: mainRedColor,
              ),
            ],
          ),
          content: SubTitleText(
            text: "exit_app_message".tr(),
            align: TextAlign.start,
            color: blue800,
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  child: GoButton(
                    fun: () {
                      debugPrint("will cancel the dialog");
                      Navigator.of(context).pop(false);
                      debugPrint("canceled the dialog");
                    },
                    titleKey: "cancel".tr(),
                    btColor: secBlueColor,
                    textColor: mainBlueColor,
                  ),
                ),
                SizedBox(width: edge * 0.5),
                Expanded(
                  child: GoButton(
                    fun: () {
                      Navigator.of(context).pop(true);
                    },
                    titleKey: "exit".tr(),
                    btColor: mainRedColor,
                    textColor: whiteColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      );

      if (shouldPop == true && context.mounted) {
        SystemNavigator.pop();
      }
    } finally {
      _isShowingDialog = false;
    }
  }
}