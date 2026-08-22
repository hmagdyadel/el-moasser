import 'dart:async';
import 'dart:io';

//import 'package:clarity_flutter/clarity_flutter.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_displaymode/flutter_displaymode.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jailbreak_root_detection/jailbreak_root_detection.dart';
//import 'package:hive_flutter/hive_flutter.dart';
//import 'package:jailbreak_root_detection/jailbreak_root_detection.dart';

import 'core/constants/api_keys.dart';
import 'core/di/dependency_injection.dart';
import 'core/helpers/device_utilities.dart';
import 'core/helpers/storage_utilities.dart';
import 'core/networking/api_service.dart';
import 'core/routing/app_router.dart';
import 'el_moasser.dart';
import 'flavors/flavor_config.dart';

Future<void> sharedMain({
  required Flavor flavor,
  required String baseUrl,
}) async {
  if (kReleaseMode) {
    debugPrint = (String? message, {int? wrapWidth}) {};
  }

  WidgetsFlutterBinding.ensureInitialized();

  // Use the highest available refresh rate on Android (90Hz/120Hz).
  // iOS manages this automatically so no action needed there.
  if (Platform.isAndroid) {
    await FlutterDisplayMode.setHighRefreshRate();
  }

  await EasyLocalization.ensureInitialized();

  // A forgotten --dart-define shows up as an empty header and a puzzling 401 at
  // runtime, so surface it here instead. Debug-only: never crash a release build
  // in a user's hands over this.
  assert(() {
    final missing = ApiKeys.missing;
    if (missing.isNotEmpty) {
      debugPrint(
        '⚠️  Missing API key --dart-define(s): ${missing.join(', ')}\n'
        '    See build_keys.example.json / lib/cmd_cmmands for the build command.',
      );
    }
    return true;
  }());

  // Configure environment
  FlavorConfig(flavor: flavor, baseUrl: baseUrl);

  //final insecureDevice = false;

  final insecureDevice = await _securityGate();
  await StorageUtilities.init();
  await setupGetIt(); // Fast registration
  initBackgroundServices(); // Fire heavy services in background

  DeviceUtilities().init();

  // Only the account data is needed to decide the first route, so it is the
  // one remaining blocking call. It's wrapped in a timeout because on some
  // budget Android devices (e.g. ALI NX1) the flutter_secure_storage native
  // call can stall indefinitely while the debug VM service is attaching,
  // leaving the app stuck on the native launch logo. If it does stall we
  // proceed as logged-out and let the accounts load in the background.
  await UserUtilities().init().timeout(
    const Duration(seconds: 5),
    onTimeout: () {
      debugPrint(
        '⚠️ UserUtilities.init() timed out — proceeding as logged-out '
        'and loading accounts in background.',
      );
      unawaited(
        UserUtilities().init().catchError((Object e) {
          debugPrint('Background UserUtilities.init() failed: $e');
        }),
      );
    },
  );

  // Firebase is deliberately NOT awaited here. It talks to Play Services and
  // on a cold/first launch that can stall for a long time, which held back the
  // first frame and left the app sitting on the native launch logo. Nothing
  // before the splash needs it, so it initialises alongside the UI and the FCM
  // token is fetched once it lands.
  unawaited(
    Firebase.initializeApp().then((_) {
      _getFCMToken();
    }).catchError((Object e) {
      debugPrint('Firebase init failed: $e');
    }),
  );

  //todo:clarity
  // final config = ClarityConfig(
  //     projectId: "tmy6h7pasq",
  //     logLevel: LogLevel
  //         .None // Note: Use "LogLevel.Verbose" value while testing to debug initialization issues.
  //     );
  // SyncfusionLicense.registerLicense('Ngo9BigBOggjHTQxAR8/V1JFaF5cXGRCf1NpR2JGfV5ycUVCalhTTnReUiweQnxTdEBiWX5acHBRRGJdVER0X0leYg==');

  // runApp(
  //   ClarityWidget(
  //     clarityConfig: config,
  //     app: EasyLocalization(
  //       supportedLocales: const [Locale('en'), Locale('ar')],
  //       saveLocale: true,
  //       path: 'assets/translations',
  //       child: ElMoasser(
  //         appRouter: AppRouter(),
  //         insecureDevice: insecureDevice,
  //       ),
  //     ),
  //   ),
  // );
  //
  // debugPrintRebuildDirtyWidgets = true;

  runApp(
      EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('ar')],
        saveLocale: true,
        path: 'assets/translations',
        child: ElMoasser(
          appRouter: AppRouter(),
          insecureDevice: insecureDevice,
        ),
      )
  );

  // 🚀 Fire off heavy work in background after app runs
  _initBackgroundTasks();
}

/// Background initialization (non-blocking)
void _initBackgroundTasks() {
  Future.microtask(() async {
    // Lazy preload async services
    // unawaited(getIt.getAsync<NetworkConnectivityService>());
    unawaited(getIt.getAsync<Dio>());
    unawaited(getIt.getAsync<ApiService>());
    // AppUtilities().initFcm();
    // ScreenUtil + Hive
    // No temp-directory wipe here: the temp dir is shared with plugins that
    // cache into it (better_player's HLS segments, image/file pickers), and
    // this runs concurrently with the rest of startup. Clearing it is done on
    // logout instead, where the files being removed are known to be ours.
    await Future.wait([
      ScreenUtil.ensureScreenSize(),
      setOrientation(),
    ]);
  });
}


Future<void> setOrientation()async{
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    // DeviceOrientation.landscapeLeft,
    //DeviceOrientation.landscapeRight,
  ]);

}

// Security gate
Future<bool> _securityGate() async {
  if(FlavorConfig.isProd()){
    final detector = JailbreakRootDetection.instance;

    final isNotTrust = await detector.isNotTrust;
    final isJailBroken = await detector.isJailBroken;
    final isRealDevice = await detector.isRealDevice;

    var isDevMode = false;
    if (Platform.isAndroid) {
      isDevMode = await detector.isDevMode;
    }

    return isJailBroken || !isRealDevice || isNotTrust || isDevMode;
  }
  else {
    return false;
  }
}
void _getFCMToken() async {
  try {
    if (Platform.isIOS) {
      await FirebaseMessaging.instance.requestPermission();

      // Wait for APNS token to be available before getting the FCM token.
      String? apnsToken = await FirebaseMessaging.instance.getAPNSToken();
      if (apnsToken == null) {
        await Future.delayed(const Duration(seconds: 3));
        apnsToken = await FirebaseMessaging.instance.getAPNSToken();
      }

      if (apnsToken == null) {
        debugPrint("APNS token is null. Cannot get FCM token. (Are you on a simulator or missing Push Notification capabilities in Xcode?)");
        return;
      }
    }

    UserUtilities().firebaseToken = await FirebaseMessaging.instance.getToken();
    debugPrint("FCM token ${UserUtilities().firebaseToken}");
  } catch (e) {
    debugPrint("Error getting FCM token: $e");
  }
}
