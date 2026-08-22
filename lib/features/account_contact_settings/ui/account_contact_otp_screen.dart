import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/constants/string_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/routing/direction_routing.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/otp_pin.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../core/helpers/user_utilities.dart';
import '../../../core/theming/widgets/inner_app_bar.dart';
import '../data/enums/flow_type.dart';
import '../logic/account_contact_settings_cubit.dart';
import '../logic/account_contact_settings_state.dart';

class AccountContactOtpScreen extends StatefulWidget {
  const AccountContactOtpScreen({super.key});

  @override
  State<AccountContactOtpScreen> createState() =>
      _AccountContactOtpScreenState();
}

class _AccountContactOtpScreenState extends State<AccountContactOtpScreen> {
  late Timer _timer;
  int _resendTimeout = otpInterval;
  bool _isTimerRunning = false;
  Key _otpKey = UniqueKey();

  @override
  void initState() {
    super.initState();
    _startTimer();

    // Trigger initial OTP send for verifyPhone flow
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cubit = context.read<AccountContactSettingsCubit>();
      if (cubit.flowType == FlowType.verifyPhone) {
        cubit.resendOtp();
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _startTimer() {
    _resendTimeout = otpInterval;
    setState(() => _isTimerRunning = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() {
        if (_resendTimeout > 0) {
          _resendTimeout--;
        } else {
          t.cancel();
          _isTimerRunning = false;
        }
      });
    });
  }

  void _resetOtp() => setState(() => _otpKey = UniqueKey());

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AccountContactSettingsCubit>();
    final phone = cubit.flowType == FlowType.verifyPhone
        ? UserUtilities().userDataForActiveAccount?.phoneNumber ?? ''
        : cubit.identifier.text;
    final isEmail = phone.contains('@');
    return BlocListener<
      AccountContactSettingsCubit,
      AccountContactSettingsState
    >(
      listener: (context, state) {
        state.whenOrNull(
          success: (args) {
            context.pushNamedAndRemoveUntil(
              Routes.successScreen,
              slideDirection: SlideDirection.bottomToTop,
              predicate: false,
              arguments: args,
            );
          },
          // OTP skipped → same success navigation
          otpSkipped: () {
            context.pushNamedAndRemoveUntil(
              Routes.successScreen,
              slideDirection: SlideDirection.bottomToTop,
              predicate: false,
              arguments: cubit.flowType.successArguments(context),
            );
          },
          error: (message, _) => context.showErrorToast(message),
        );
      },
      child: PopScope(
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) {
            context.read<AccountContactSettingsCubit>().resetState();
          }
        },
        child: Scaffold(
          appBar: InnerAppBar(
            title: cubit.flowType.appBarTitleKey.tr(),
            backGroundColor: whiteColor,
            backBt: true,
          ),
          body: ListView(
            padding: EdgeInsets.symmetric(horizontal: edge, vertical: edge * 1.5),
            children: [
              SubTitleText(
                text: isEmail?"code_sent_to_email".tr():'code_sent_to_phone'.tr(),
                fontSize: 16,
                color: blue800,
                align: TextAlign.start,
              ),
              SizedBox(height: edge * 0.6),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TitleText(
                    text: (context.locale.languageCode == 'ar' && !isEmail)
                        ? _reverseForRtl(_mask(phone))
                        : _mask(phone),
                    color: blue900,
                    fontSize: 20,
                  ),
                ],
              ),
              SizedBox(height: edge * 0.6),
              SubTitleText(
                text: 'enter_code'.tr(),
                fontSize: 16,
                color: blue600,
                align: TextAlign.start,
              ),
              SizedBox(height: edge * 1.2),
              TitleText(
                text: 'code'.tr(),
                fontSize: 16,
                color: blue800,
                align: TextAlign.start,
              ),
              SizedBox(height: edge * 0.6),
              OtpPin(
                key: _otpKey,
                onSubmit: (s) => cubit.verifyOtp(s, context: context),
              ),
              SizedBox(height: edge * 0.6),
              _isTimerRunning
                  ? SubTitleText(
                      text: 'resent_hint'.tr(args: ['$_resendTimeout']),
                      fontSize: 13,
                      color: blue500,
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SubTitleText(
                          text: 'codeNotSent'.tr(),
                          fontSize: 14,
                          color: blue700,
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () {
                            _timer.cancel();
                            _resetOtp();
                            cubit.resendOtp();
                            _startTimer();
                          },
                          child: TitleText(
                            text: 'sendCode'.tr(),
                            fontSize: 14,
                            color: mainBlueColor,
                          ),
                        ),
                      ],
                    ),
              SizedBox(height: edge * 0.6),
              // Skip button appears after 3 resends — restricted to email only
              BlocBuilder<
                AccountContactSettingsCubit,
                AccountContactSettingsState
              >(
                buildWhen: (p, c) => p != c,
                builder: (context, _) => AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  transitionBuilder: (child, anim) => FadeTransition(
                    opacity: anim,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.2),
                        end: Offset.zero,
                      ).animate(anim),
                      child: child,
                    ),
                  ),
                  child: (cubit.canSkipOtp && cubit.flowType == FlowType.updateEmail)
                      ? GestureDetector(
                          key: const ValueKey('skip_btn'),
                          onTap: cubit.skipOtpVerification,
                          child: SubTitleText(
                            text: 'skip_verification'.tr(),
                            color: mainBlueColor,
                            fontSize: 14,
                          ),
                        )
                      : const SizedBox.shrink(key: ValueKey('empty')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _mask(String value) {
    if (value.isEmpty) return '';

    if (value.contains('@')) {
      final parts = value.split('@');
      final localPart = parts[0];
      final domain = parts[1];

      if (localPart.length <= 3) return value;

      final visible = localPart.substring(0, 3);
      final bulletCount = localPart.length - 3 > 7 ? 7 : localPart.length - 3;
      final masked = '•' * bulletCount;
      return '$visible$masked@$domain';
    }

    // Phone masking
    if (value.length <= 3) return value;

    final bulletCount = value.length > 10 ? 7 : value.length - 3;
    return '•' * bulletCount + value.substring(value.length - 3);
  }

  String _reverseForRtl(String masked) {
    if (masked.length < 3) return masked;
    final last3 = masked.substring(masked.length - 3);
    final bullets = masked.substring(0, masked.length - 3);
    return '$last3$bullets';
  }
}
