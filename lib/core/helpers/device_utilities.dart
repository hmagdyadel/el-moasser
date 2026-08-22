import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_windowmanager_plus/flutter_windowmanager_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:android_id/android_id.dart';

import '../../flavors/flavor_config.dart';
import '../services/prevent_screenshot.dart';

class DeviceUtilities {
  static final DeviceUtilities _instance = DeviceUtilities._internal();


  factory DeviceUtilities() {
    return _instance;
  }

  DeviceUtilities._internal();


  DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
  String appVersion = '';
  final ValueNotifier<bool> isRecordingNotifier = ValueNotifier(false);


  Future<void> init() async {
    if (FlavorConfig.isProd()) {
      secureApp();
    }
    appVersion = await getAppVersion();

  }
  void secureApp() async {
    await enableSecureMode();
    iosPreventScreenShot();
  }
  Future<void> enableSecureMode() async {
    await FlutterWindowManagerPlus.addFlags(
        FlutterWindowManagerPlus.FLAG_SECURE);
  }

  Future<String> getAppVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    final version = packageInfo.version; // e.g. 1.0.11
    final buildNumber = packageInfo.buildNumber; // e.g. 10
    return '$version+$buildNumber'; // e.g. 1.0.11+10
  }

  void iosPreventScreenShot() {
    ScreenRecordingDetector.startListening((isRecording) {
      isRecordingNotifier.value = isRecording;
    });

    ScreenRecordingDetector.isScreenBeingRecorded().then((isRecording) {
      isRecordingNotifier.value = isRecording;
    });
  }

  Future<String> getUniqueDeviceId() async {
    if (Platform.isAndroid) {
      final deviceId = await const AndroidId().getId();
      return deviceId??'emptyDeviceId';
    } else {
      IosDeviceInfo iosInfo = await deviceInfoPlugin.iosInfo;
      return iosInfo.identifierForVendor!;
    }
  }
  bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.shortestSide >= 600;
  }

}