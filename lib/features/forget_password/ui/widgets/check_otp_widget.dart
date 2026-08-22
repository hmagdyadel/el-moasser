import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/device_utilities.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/string_constants.dart';
import '../../../../core/theming/widgets/otp_pin.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../data/model/forget_password_otp_arguments.dart';
import '../../logic/forget_password_cubit.dart';

class CheckOtpWidget extends StatefulWidget {
  final ForgetPassOtpArguments arguments;

  const CheckOtpWidget({super.key, required this.arguments});

  @override
  State<CheckOtpWidget> createState() => _CheckOtpWidgetState();
}

class _CheckOtpWidgetState extends State<CheckOtpWidget> {
  late Timer _timer;
  int _resendTimeout = otpInterval;
  bool _isTimerRunning = false;
  String userCode = '';

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void startTimer() {
    const oneSecond = Duration(seconds: 1);
    _timer = Timer.periodic(oneSecond, (timer) {
      setState(() {
        if (_resendTimeout > 0) {
          _resendTimeout--;
        } else {
          _timer.cancel();
          _isTimerRunning = false;
        }
      });
    });
    _isTimerRunning = true;
  }

  void resetTimer() {
    _resendTimeout = otpInterval; // Timeout in seconds
    _isTimerRunning = false;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment:DeviceUtilities().isTablet(context)? CrossAxisAlignment.center:CrossAxisAlignment.start,
        children: [
          SubTitleText(
            text: widget.arguments.isPhone == true
                ? "code_sent_to_phone".tr()
                : "code_sent_to_email".tr(),
            color: blue600,
          ),
          SizedBox(
            height: edge * 0.7,
          ),
          Center(
              child: TitleText(
            text: widget.arguments.user,
            color: blue900,
            fontSize: 24,
          )),
          SizedBox(
            height: edge * 0.5,
          ),
          SubTitleText(
              text: widget.arguments.isPhone == true
                  ? "enter_otp".tr()
                  : "enter_code_email".tr()),
          SizedBox(height: edge * 1.2),
          TitleText(
            text: "code".tr(),
            fontSize: 16,
            color: blue800,
          ),
          SizedBox(
            height: edge / 2,
          ),
          OtpPin(onSubmit: widget.arguments.onSubmit),
          SizedBox(
            height: edge / 2,
          ),
          Row(
            children: [
              _isTimerRunning
                  ? Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SubTitleText(
                            text: "codeNotSent".tr(),
                            color: blue700,
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          TitleText(
                            text: "resent_hint".tr(args: ['$_resendTimeout']),
                            fontSize: 13,
                            color: blue600,
                          ),
                        ],
                      ),
                    )
                  : Expanded(
                      child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SubTitleText(
                          text: "codeNotSent".tr(),
                          color: blue700,
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                        GestureDetector(
                          onTap: () {
                            _resendTimeout = otpInterval;
                            startTimer();
                            context.read<ForgetPasswordCubit>().sendOtp(goToNext: false);
                          },
                          child: TitleText(
                            text: "sendCode".tr(),
                            fontSize: 16,
                            color: mainBlueColor,
                          ),
                        )
                      ],
                    )),
            ],
          ),
        ],
      ),
    );
  }
}
