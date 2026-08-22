import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/routing/routes.dart';
import 'package:el_moasser_app/core/theming/widgets/inner_app_bar.dart';
import 'package:el_moasser_app/core/theming/widgets/language_switcher.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/app_settings.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/custom_switcher.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import '../../../core/constants/app_enums.dart';
import '../../notifications/logic/notification_cubit.dart';
import 'widgets/delete_account_bottom_sheet.dart';
import 'widgets/notification_settings_bottom_sheet.dart';
import 'widgets/video_quality_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> with WidgetsBindingObserver {
  bool videoAutoPlay = AppSettings.defaultVideoAutoPlay;
  bool activeNotification = true;
  String? _videoQuality;
  bool _isCheckingPermission = false;
  DateTime? _lastResumeTime;



  Future<void> _handleNotificationToggle() async {
    final bool isCurrentlyEnabled = activeNotification;

    await showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => NotificationSettingsBottomSheet(isCurrentlyEnabled: isCurrentlyEnabled),
    );

    // Check status after returning (if app wasn't killed)
    await _loadNotificationStatus();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadSettings();
    _loadNotificationStatus();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) {
      final now = DateTime.now();

      if (_lastResumeTime == null || now.difference(_lastResumeTime!) > Duration(milliseconds: 500)) {
        _lastResumeTime = now;
        _loadNotificationStatus();
      }
    }
  }

  Future<void> _loadNotificationStatus() async {
    if (_isCheckingPermission) return; // 👈 prevent overlap

    _isCheckingPermission = true;

    try {
      // Read the live OS permission rather than any stored flag, so a
      // first-time grant (or a change made in the device settings) is always
      // reflected. On iOS, provisional authorization also delivers
      // notifications, so treat it as enabled.
      final status = await Permission.notification.status;

      if (!mounted) return;

      setState(() {
        activeNotification = status.isGranted || status.isProvisional;
      });
    } catch (e) {
      // optional: log error
    } finally {
      _isCheckingPermission = false;
    }
  }

  Future<void> _loadSettings() async {
    final autoPlay = await AppSettings.getVideoAutoPlay();
    final quality = await AppSettings.getVideoQuality();
    if (!mounted) return;
    setState(() {
      videoAutoPlay = autoPlay;
      _videoQuality = quality;
    });
  }

  String get _qualityLabel {
    if (_videoQuality == null) return "";
    return switch (_videoQuality!) {
      '360' => '360 p',
      '480' => '480 p',
      '720' => '720 p',
      '1080' => '1080 p',
      _ => 'auto'.tr(),
    };
  }

  bool get _isStudentOrTeacher {
    final userType = UserUtilities().userDataForActiveAccount?.userType;
    return userType == UserTypeEnum.student.name || userType == UserTypeEnum.teacher.name;
  }

  @override
  Widget build(BuildContext context) {
    final currentLocale = context.locale;
    return Scaffold(
      key: ValueKey(currentLocale.languageCode),
      appBar: InnerAppBar(backGroundColor: whiteColor, backBt: true, title: "settings".tr()),
      body: SingleChildScrollView(
        padding: .all(edge),

        child: Column(
          crossAxisAlignment: .start,
          children: [
            if (!(UserUtilities().loginData?.actAsChild ?? false)) ...[
              // account settings
              TitleText(text: "account_settings".tr(), color: blue800, fontSize: 18),

              PressScale(
                onTap: () {
                  context.pushNamed(Routes.editPersonalInfoScreen);
                },
                child: Container(
                  width: width.w,
                  height: 55,
                  margin: .only(bottom: 10, top: 10),
                  padding: .symmetric(horizontal: edge),
                  decoration: BoxDecoration(color: blue50, borderRadius: .circular(radiusInput)),
                  child: Row(
                    children: [
                      SubTitleText(text: "personal_information".tr()),
                      Spacer(),
                      Transform.rotate(
                        angle: !(context.locale.languageCode == "ar") ? 3.14 : 0,
                        child: SvgPicture.asset(Assets.svgsArrowLeft),
                      ),
                    ],
                  ),
                ),
              ),
              if (_isStudentOrTeacher) ...[
                PressScale(
                  onTap: () {
                    //  context.pushNamed(Routes.);
                    context.pushNamed(Routes.editEducationalInfoScreen);
                  },
                  child: Container(
                    width: width.w,
                    height: 55,
                    margin: .only(bottom: 10),
                    padding: .symmetric(horizontal: edge),
                    decoration: BoxDecoration(color: blue50, borderRadius: .circular(radiusInput)),
                    child: Row(
                      children: [
                        SubTitleText(text: "education_information".tr()),
                        Spacer(),
                        Transform.rotate(
                          angle: !(context.locale.languageCode == "ar") ? 3.14 : 0,
                          child: SvgPicture.asset(Assets.svgsArrowLeft),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              PressScale(
                onTap: () {
                  context.pushNamed(Routes.loginInformationScreen);
                },
                child: Container(
                  width: width.w,
                  height: 55,
                  margin: .only(bottom: 10),
                  padding: .symmetric(horizontal: edge),
                  decoration: BoxDecoration(color: blue50, borderRadius: .circular(radiusInput)),
                  child: Row(
                    children: [
                      SubTitleText(text: "login_information".tr()),
                      Spacer(),
                      Transform.rotate(
                        angle: !(context.locale.languageCode == "ar") ? 3.14 : 0,
                        child: SvgPicture.asset(Assets.svgsArrowLeft),
                      ),
                    ],
                  ),
                ),
              ),

              PressScale(
                onTap: () {
                  context.pushNamed(Routes.changePasswordScreen);
                },
                child: Container(
                  width: width.w,
                  height: 55,
                  margin: .only(bottom: 20),
                  padding: .symmetric(horizontal: edge),
                  decoration: BoxDecoration(color: blue50, borderRadius: .circular(radiusInput)),
                  child: Row(
                    children: [
                      SubTitleText(text: "change_password".tr()),
                      Spacer(),
                      Transform.rotate(
                        angle: !(context.locale.languageCode == "ar") ? 3.14 : 0,
                        child: SvgPicture.asset(Assets.svgsArrowLeft),
                      ),
                    ],
                  ),
                ),
              ),
            ],

            // application settings
            TitleText(text: "app_settings".tr(), color: blue800, fontSize: 18),

            Container(
              width: width.w,
              height: 55,
              margin: .only(bottom: 10, top: 10),
              padding: .symmetric(horizontal: edge),
              decoration: BoxDecoration(color: blue50, borderRadius: .circular(radiusInput)),
              child: Row(
                children: [
                  SubTitleText(text: "language".tr()),
                  Spacer(),
                  LanguageSwitcher(
                    onChanged: () {
                      context.read<NotificationCubit>().getGeneralInformation();
                    },
                  ),
                ],
              ),
            ),

            if (_isStudentOrTeacher) ...[
              Container(
                width: width.w,
                height: 55,
                margin: .only(bottom: 10),
                padding: .symmetric(horizontal: edge),
                decoration: BoxDecoration(color: blue50, borderRadius: .circular(radiusInput)),
                child: Row(
                  children: [
                    SubTitleText(text: "auto_play_video".tr()),
                    Spacer(),
                    AndroidLikeSwitch(
                      value: videoAutoPlay,
                      onChanged: (bool value) async {
                        setState(() {
                          videoAutoPlay = !videoAutoPlay;
                        });
                        await AppSettings.setVideoAutoPlay(value);
                      },
                    ),
                  ],
                ),
              ),

              PressScale(
                onTap: () async {
                  final result = await showModalBottomSheet<String>(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (_) => VideoQualityBottomSheet(
                      selectedValue: _videoQuality ?? AppSettings.defaultVideoQuality,
                    ),
                  );
                  if (result != null) {
                    setState(() => _videoQuality = result);
                    await AppSettings.setVideoQuality(result);
                  }
                },
                child: Container(
                  width: width.w,
                  height: 55,
                  margin: EdgeInsets.only(bottom: 20),
                  padding: EdgeInsets.symmetric(horizontal: edge),
                  decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInput)),
                  child: Row(
                    children: [
                      SubTitleText(text: "video_quality".tr()),
                      Spacer(),
                      Directionality(
                        textDirection: .ltr,
                        child: TitleText(text: _qualityLabel, color: mainBlueColor, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            // notification settings
            TitleText(text: "notifications".tr(), color: blue800, fontSize: 18),
            Container(
              width: width.w,
              height: 55,
              margin: .only(bottom: 20, top: 10),

              padding: .symmetric(horizontal: edge),
              decoration: BoxDecoration(color: blue50, borderRadius: .circular(radiusInput)),
              child: Row(
                children: [
                  SubTitleText(text: "allow_notifications".tr()),
                  Spacer(),
                  // Notification switcher - was using old dummy logic
                  AndroidLikeSwitch(
                    value: activeNotification,
                    onChanged: (_) async {
                      await _handleNotificationToggle();
                    },
                  ),
                ],
              ),
            ),

            // other settings
            if (!(UserUtilities().loginData?.actAsChild ?? false)) ...[
              TitleText(text: "other".tr(), color: blue800, fontSize: 18),
              PressScale(
                onTap: () {
                  showDeleteAccountDialog(context);
                },
                child: Container(
                  width: width.w,
                  height: 55,
                  margin: .only(bottom: 10, top: 10),
                  padding: .symmetric(horizontal: edge),
                  decoration: BoxDecoration(color: blue50, borderRadius: .circular(radiusInput)),
                  child: Row(
                    children: [
                      SubTitleText(text: "delete_account".tr(), color: mainRedColor),
                      Spacer(),
                      Transform.rotate(
                        angle: !(context.locale.languageCode == "ar") ? 3.14 : 0,
                        child: SvgPicture.asset(Assets.svgsArrowLeft),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
