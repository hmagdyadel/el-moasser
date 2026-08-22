import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/string_constants.dart';
import '../../../../core/models/success_screen_arguments.dart';
import '../../../../core/routing/direction_routing.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/otp_pin.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../logic/register_cubit.dart';
import '../../logic/register_state.dart';

class AccountConfirmation extends StatefulWidget {
  final String? studentId;
  const AccountConfirmation({super.key, this.studentId});

  @override
  State<AccountConfirmation> createState() => _AccountConfirmationState();
}

class _AccountConfirmationState extends State<AccountConfirmation> {
  late Timer _timer;
  int _resendTimeout = otpInterval;
  bool _isTimerRunning = false;
  String userCode = '';
  Key _otpPinKey = UniqueKey();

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
    _timer.cancel(); // Cancel the current timer
    _resendTimeout = otpInterval; // Reset timeout
    _isTimerRunning = false;
  }

  void resetOtpInput() {
    setState(() {
      _otpPinKey = UniqueKey(); // Change the key to force rebuild of OtpPin
    });
  }

  @override
  Widget build(BuildContext context) {
    // Get the phone number
    final String phoneNumber = context.read<RegisterCubit>().phoneNumber.text;

    return ListView(
      children: [
        SubTitleText(
          text: "code_sent_to_phone".tr(),
          fontSize: 16,
          color: blue800,
          align: TextAlign.start,
        ),
        SizedBox(height: edge * 0.6),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TitleText(
              text: !(context.locale.languageCode == "ar")
                  ? maskPhoneNumber(phoneNumber)
                  : reversePhoneDisplay(maskPhoneNumber(phoneNumber)),
              color: blue900,
              fontSize: 24,
            ),
          ],
        ),
        SizedBox(height: edge * 0.6),
        SubTitleText(
          text: "enter_code".tr(),
          fontSize: 16,
          color: blue800,
          align: TextAlign.start,
        ),
        SizedBox(height: edge * 0.6),
        TitleText(text: "code".tr(), fontSize: 16, color: blue800),
        SizedBox(height: edge * 0.6),
        BlocBuilder<RegisterCubit, RegisterStates>(
          buildWhen: (previous, current) => current != previous,
          builder: (context, current) {
            return OtpPin(
              key: _otpPinKey,

              onSubmit: (s) {
                context.read<RegisterCubit>().verifyOTP(s);
                debugPrint(s);
              },
            );
          },
        ),
        SizedBox(height: edge * 0.6),
        BlocBuilder<RegisterCubit, RegisterStates>(
          builder: (context, state) {
            final cubit = context.read<RegisterCubit>();
            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              child: cubit.canSkipOtp
                  ? Center(
                      key: const ValueKey('skip'),
                      child: GestureDetector(
                        onTap: cubit.skipOtpVerification,
                        child: SubTitleText(
                          text: "skip_verification".tr(),
                          fontSize: 14,
                          color: mainBlueColor,
                        ),
                      ),
                    )
                  : Row(
                      key: const ValueKey('resend'),
                      children: [
                        _isTimerRunning
                            ? Expanded(
                                child: SubTitleText(
                                  text: "resent_hint".tr(args: ['$_resendTimeout']),
                                  fontSize: 13,
                                  color: blue500,
                                ),
                              )
                            : Expanded(
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SubTitleText(
                                      text: "codeNotSent".tr(),
                                      fontSize: 14,
                                      color: blue500,
                                    ),
                                    const SizedBox(width: 8),
                                    GestureDetector(
                                      onTap: () {
                                        resetTimer();
                                        resetOtpInput();
                                        context.read<RegisterCubit>().resendOtp();
                                        startTimer();
                                      },
                                      child: SubTitleText(
                                        text: "sendCode".tr(),
                                        fontSize: 14,
                                        color: mainBlueColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                      ],
                    ),
            );
          },
        ),
        SizedBox(height: edge * 0.6),
        BlocListener<RegisterCubit, RegisterStates>(
          listenWhen: (previous, current) => current != previous,
          listener: (context, current) {
            current.whenOrNull(
              successRegister: (data) {
                final isUnlinkFlow = widget.studentId != null;
                final isParent = UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.parent.name;

                context.pushNamedAndRemoveUntil(
                  Routes.successScreen,
                  slideDirection: SlideDirection.bottomToTop,
                  predicate: false,
                  arguments: SuccessScreenArguments(
                    headTitle: "congratulations".tr(),
                    lottieUrl: Assets.lottieFilesAccountCreatedSuccessfully,
                    title: isUnlinkFlow
                        ? "account_unlinked_successfully".tr()
                        : "account_created_successfully".tr(),
                    subtitle: "account_created_successfully_hint".tr(),
                    buttonText: isUnlinkFlow
                        ? "back_home".tr()
                        :isParent? "navigate_to_account".tr():"completingInformation".tr(),
                    fun: () => _onSuccessButtonTap(context, isUnlinkFlow, isParent),
                  ),
                );
              },
              error: (message, errors) {
                context.showErrorToast(message);
              },
            );
          },
          child: const SizedBox.shrink(),
        ),
      ],
    );
  }
  void _onSuccessButtonTap(BuildContext context, bool isUnlinkFlow, bool isParent) {
    final route = (isParent || isUnlinkFlow)
        ? Routes.landingScreen
        : Routes.completeRegistrationInformation;

    context.pushNamedAndRemoveUntil(route, predicate: false);
  }
  // Helper function to mask the phone number
  String maskPhoneNumber(String phoneNumber) {
    if (phoneNumber.isEmpty) return "";

    // Show only the last 3 digits
    if (phoneNumber.length <= 3) {
      return phoneNumber;
    } else {
      // Create bullet points for all digits except the last 3
      final bullets = ' •' * (phoneNumber.length - 3);
      final lastThreeDigits = phoneNumber.substring(phoneNumber.length - 3);
      return "$bullets$lastThreeDigits";
    }
  }

  // Helper function to reverse the display for RTL languages
  String reversePhoneDisplay(String maskedNumber) {
    if (maskedNumber.isEmpty) return "";

    // For RTL languages, we want the last 3 digits to appear on the left
    // So we need to reverse the order - get last 3 digits first, then bullets
    final int length = maskedNumber.length;
    final String lastThreeDigits = maskedNumber.substring(length - 3);
    final String bullets = maskedNumber.substring(0, length - 3);

    return "$lastThreeDigits$bullets";
  }
}
