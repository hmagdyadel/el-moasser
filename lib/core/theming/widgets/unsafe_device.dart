import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

import '../../../generated/assets.dart';
import '../../constants/dimensions_constants.dart';
import '../managers/color_manager.dart';
import 'decision_dialog.dart';
import 'go_button.dart';
import 'subtitle_text.dart';
import 'title_text.dart';

class UnsafeDevice extends StatelessWidget {
  const UnsafeDevice({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: mainBlueColor,
        body: Stack(
          children: [
            Container(
              width: width.w,
              height: 300.h,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(Assets.imagesLoginBackground),
                  fit: BoxFit.cover,
                ),
              ),
              child: Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: EdgeInsets.only(top: edge / 2),
                  child: TitleText(
                    text: "unsafe_device".tr(),
                    fontSize: 30,
                    color: whiteColor,
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: double.infinity,
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height * 0.55,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    //Spacer(),
                    Lottie.asset(
                      Assets.lottieFilesBan,
                      width: 280.w,
                      height: 280.h,
                    ),

                    TitleText(
                      text: "unsafe_device_hint".tr(),
                      fontSize: 20,
                      color: whiteColor,
                    ),
                    SizedBox(
                      height: edge * 1.5,
                    ),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: edge),
                      child: SubTitleText(
                        text: "unsafe_device_description".tr(),
                        color: whiteColor,
                      ),
                    ),
                    // Spacer(),
                  ],
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: Container(
          padding: EdgeInsets.symmetric(
              horizontal: edge * 1.3, vertical: edge * 2.5),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GoButton(
                fun: () {
                  _showExitDialog(context);
                },
                titleKey: "exit_".tr(),
                btColor: whiteColor,
                textColor: mainBlueColor,
              ),
            ],
          ),
        ));
  }

  void _showExitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        // Use the original context that has access to ProfileCubit
        return DecisionDialog(
          title: "exit_".tr(),
          message: 'unsafe_device_description'.tr(),
          positiveButtonTitle: 'exit_'.tr(),
          positiveFun: () async {
            if (Platform.isAndroid) {
              SystemNavigator.pop();
            } else if (Platform.isIOS) {
              exit(0);
            }
          },
          negativeButtonTitle: 'back'.tr(),
          negativeFun: () => Navigator.of(dialogContext).pop(),
          isLoading: false,
        );
      },
    );
  }
}
