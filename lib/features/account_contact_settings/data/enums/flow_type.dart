// features/account_contact_settings/data/enums/flow_type.dart

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/models/success_screen_arguments.dart';
import '../../../../generated/assets.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/services/navigation_service.dart';
import '../../../../core/helpers/extensions.dart';

enum FlowType { verifyPhone, updatePhone, updateEmail }

extension FlowTypeConfig on FlowType {
  bool get hasPasswordStep =>
      this == FlowType.updatePhone || this == FlowType.updateEmail;

  bool get isEmailFlow => this == FlowType.updateEmail;

  String get appBarTitleKey {
    switch (this) {
      case FlowType.verifyPhone:
        return 'verify_phone_title';
      case FlowType.updatePhone:
        return 'edit_phone_number';
      case FlowType.updateEmail:
        return 'edit_email';
    }
  }

  String get descriptionKey {
    switch (this) {
      case FlowType.verifyPhone:
        return 'verify_phone_description';
      case FlowType.updatePhone:
        return 'enter_phone';
      case FlowType.updateEmail:
        return 'enter_email';
    }
  }

  String get inputTitleKey {
    switch (this) {
      case FlowType.verifyPhone:
        return 'phone_number';
      case FlowType.updatePhone:
        return 'phone_number';
      case FlowType.updateEmail:
        return 'email';
    }
  }

  String get inputHintKey {
    switch (this) {
      case FlowType.verifyPhone:
        return 'phone_hint';
      case FlowType.updatePhone:
        return 'phone_hint';
      case FlowType.updateEmail:
        return 'email';
    }
  }

  String get passwordDescriptionKey {
    switch (this) {
      case FlowType.updatePhone:
        return 'enter_phone'; // "Enter your password to update your phone"
      case FlowType.updateEmail:
        return 'edit_email_desription'; // "Enter your password to update your email"
      case FlowType.verifyPhone:
        return ''; // never shown — no password step
    }
  }

  TextInputType get keyboardType {
    switch (this) {
      case FlowType.verifyPhone:
      case FlowType.updatePhone:
        return TextInputType.phone;
      case FlowType.updateEmail:
        return TextInputType.emailAddress;
    }
  }

  SuccessScreenArguments successArguments(BuildContext context) {
    switch (this) {
      case FlowType.verifyPhone:
        return SuccessScreenArguments(
          headTitle: 'congratulations'.tr(),
          lottieUrl: Assets.lottieFilesPhoneChangedSuccessfully,
          title: 'phone_verified_title'.tr(),
          subtitle: 'phone_verified_subtitle'.tr(),
          buttonText: 'go_profile'.tr(),
          fun: () {
            NavigationService.navigatorKey.currentContext
                ?.pushNamedAndRemoveUntil(
              Routes.landingScreen,
              predicate: false
                ,arguments: 4
            );
          },
        );
      case FlowType.updatePhone:
        return SuccessScreenArguments(
          headTitle: 'congratulations'.tr(),
          lottieUrl: Assets.lottieFilesPhoneChangedSuccessfully,
          title: 'phone_updated_title'.tr(),
          subtitle: 'phone_updated_subtitle'.tr(),
          buttonText: 'back_home'.tr(),
          fun: () {
            NavigationService.navigatorKey.currentContext
                ?.pushNamedAndRemoveUntil(
              Routes.landingScreen,
              predicate: false,
            );
          },
        );
      case FlowType.updateEmail:
        return SuccessScreenArguments(
          headTitle: 'congratulations'.tr(),
          lottieUrl: Assets.lottieFilesEmailUpdatedSuccessfully,
          title: 'email_updated_title'.tr(),
          subtitle: 'email_updated_subtitle'.tr(),
          buttonText: 'back_home'.tr(),
          fun: () {
            NavigationService.navigatorKey.currentContext
                ?.pushNamedAndRemoveUntil(
              Routes.landingScreen,
              predicate: false,
            );
          },
        );
    }
  }
}