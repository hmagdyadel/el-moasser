import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constants/string_constants.dart';
import '../models/success_screen_arguments.dart';
import '../routing/direction_routing.dart';
import '../routing/routes.dart';

class NavigationService {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  /// Global route observer — register in MaterialApp.navigatorObservers
  /// and subscribe via RouteAware mixin in any widget that needs didPopNext.
  ///
  /// Uses PageRouteDynamic (not ModalRoute) so that only full-screen
  /// navigations trigger didPopNext — bottom sheets and dialogs are
  /// PopupRoutes, not PageRoutes, and will be silently ignored.
  static final RouteObserver<PageRoute<dynamic>> routeObserver =
      RouteObserver<PageRoute<dynamic>>();

  // Add a flag to prevent multiple simultaneous logouts
  static bool _isLoggingOut = false;

  // Centralized logout method
  static Future<void> handleLogout() async {
    if (_isLoggingOut) return;
    _isLoggingOut = true;

    try {
      final userUtilities = UserUtilities();
      final activeUserId = userUtilities.loginData?.userData.id;
      userUtilities.activeChildForParent=null;
      if (activeUserId != null) {
        // Remove ONLY active account
        await userUtilities.removeAccount(activeUserId);

      }

      final context = navigatorKey.currentContext;
      if (context != null && !_isOnLoginScreen()) {
        if(context.mounted){
          context.pushNamedAndRemoveUntil(
            Routes.loginScreen,
            predicate: false,
          );
        }
      }
    } finally {
      Future.delayed(const Duration(seconds: 1), () {
        _isLoggingOut = false;
      });
    }
  }


  static Future<void> handleBlockedUser() async {
    if (_isLoggingOut) return;
    _isLoggingOut = true;

    try {
      final userUtilities = UserUtilities();
      final activeUserId = userUtilities.userDataForActiveAccount?.id;
      userUtilities.activeChildForParent=null;
      if (activeUserId != null) {
        // Remove ONLY active account
        await userUtilities.removeAccount(activeUserId);
      }

      final context = navigatorKey.currentContext;
      if (context != null) {
        if(context.mounted){
          final arguments = SuccessScreenArguments(
              headTitle: "blocked_account_title".tr(),
              title: "blocked_account_hint".tr(),
              subtitle: "blocked_account_description".tr(),
              lottieUrl: Assets.lottieFilesAccountBan,
              buttonText: "technical_support_call".tr(),
              fun:()=> launchUrl(Uri(scheme: 'tel', path: technicalSupportPhone)),
              secondButtonText: "logout".tr(),
              secondButtonFun:()=> NavigationService.handleLogout()
          );

          context.pushNamedAndRemoveUntil(
            Routes.successScreen,
            predicate: false,
            arguments: arguments,
              slideDirection: SlideDirection.bottomToTop
          );
        }
      }
    } finally {
      Future.delayed(const Duration(seconds: 1), () {
        _isLoggingOut = false;
      });
    }
  }

  // Check if we're already on login screen
  static bool _isOnLoginScreen() {
    final currentContext = navigatorKey.currentContext;
    if (currentContext == null) return false;

    final currentRoute = ModalRoute.of(currentContext)?.settings.name;
    return currentRoute == Routes.loginScreen;
  }

  // Check if logout is in progress
  static bool get isLoggingOut => _isLoggingOut;
}