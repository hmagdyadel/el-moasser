import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

import '../../../generated/assets.dart';
import '../../constants/dimensions_constants.dart';
import '../../models/success_screen_arguments.dart';
import '../../services/network_retry_service.dart';
import '../managers/color_manager.dart';
import 'go_button.dart';
import 'subtitle_text.dart';
import 'title_text.dart';

class SuccessScreen extends StatefulWidget {
  final SuccessScreenArguments arguments;

  const SuccessScreen({super.key, required this.arguments});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen>
    with AutoRetryOnNetworkMixin {
  @override
  void onNetworkRestored() {
    debugPrint('🌐 SuccessScreen: Network restored! Executing auto-retry…');
    // Automatically trigger retry when internet comes back
    if (widget.arguments.fun != null) {
      widget.arguments.fun!();
    }
  }

  @override
  Widget build(BuildContext context) {
    final arguments = widget.arguments;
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
              child: Container(
                padding: EdgeInsets.only(
                  top: edge / 2,
                  right: edge,
                  left: edge,
                ),
                child: TitleText(
                  text: arguments.headTitle.toString(),
                  fontSize: 24,
                  color: whiteColor,
                  align: TextAlign.center,
                  maxLine: 2,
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
                    arguments.lottieUrl ?? '',
                    width: 280.w,
                    height: 280.h,
                  ),
                  if (arguments.title?.isNotEmpty ?? false)
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: edge),
                      child: TitleText(
                        text: arguments.title.toString(),
                        fontSize: 20,
                        color: whiteColor,
                        maxLine: 2,
                      ),
                    ),
                  SizedBox(height: edge * 1.5),
                  if (arguments.subtitle?.isNotEmpty ?? false)
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: edge),
                      child: SubTitleText(
                        text: arguments.subtitle.toString(),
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
          horizontal: edge * 1.3,
          vertical: edge * 2.5,
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (arguments.secondButtonText != null)
              Padding(
                padding: EdgeInsets.only(bottom: edge),
                child: GestureDetector(
                  onTap: () => arguments.secondButtonFun!(),
                  child: SubTitleText(
                    text: arguments.secondButtonText!,
                    color: whiteColor,
                  ),
                ),
              ),
            GoButton(
              fun: () => arguments.fun != null ? arguments.fun!() : () {},
              titleKey: arguments.buttonText ?? '',
              btColor: whiteColor,
              textColor: mainBlueColor,
            ),
          ],
        ),
      ),
    );
  }
}
