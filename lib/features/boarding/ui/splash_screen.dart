import 'dart:io';

import 'package:easy_localization/easy_localization.dart' as tr;
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/helpers/storage_utilities.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/services/navigation_service.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/features/app_info/logic/app_info_cubit.dart';
import 'package:el_moasser_app/features/app_info/logic/app_info_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/dimensions_constants.dart';
import '../../../core/constants/string_constants.dart';
import '../../../core/models/success_screen_arguments.dart';
import '../../../core/routing/direction_routing.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theming/widgets/go_button.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import '../../app_info/data/app_info_response.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>with TickerProviderStateMixin {
  late AnimationController controller;
  double totalFrames = 0;
  double startFrame = 66;
  late LottieComposition composition;
  bool isLoading = true;
  bool hasNavigated = false;
  String? _isSeen;
  //late AppInfoCubit appInfoCubit;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(vsync: this);
  //  appInfoCubit = context.read<AppInfoCubit>();
   // appInfoCubit.getAppInfo();
    _loadOnboardingStatus();
  }

  Future<void> _loadOnboardingStatus() async {
    _isSeen=await StorageUtilities.getString("onBoarding");
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void setupLoopingAnimation() {
    controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && isLoading && !hasNavigated) {
        double progress = (startFrame - composition.startFrame) / totalFrames;

        controller.value = progress;
        controller.forward();
      }
    });
  }

  void animationCompleteListener(AnimationStatus status) {
    if (status == AnimationStatus.completed && mounted) {
      controller.removeStatusListener(animationCompleteListener);
      nextPage(_isSeen, context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop) {
          final shouldPop = await _showExitDialog(context);
          if (shouldPop == true && context.mounted) {
            SystemNavigator.pop();
          }
        }
      },
      child: Scaffold(
        backgroundColor: whiteColor,
        body: BlocListener<AppInfoCubit, AppInfoStatus>(
          listener: _handleAppInfoState,
          child: Center(
            child: Lottie.asset(
              Assets.lottieFilesNewSplash,
              frameRate: FrameRate.composition,
              repeat: false,
              controller: controller,
              onLoaded: (comp) {
                composition = comp;
                totalFrames = composition.endFrame - composition.startFrame;
                controller.duration = composition.duration;
                setupLoopingAnimation();
                controller.forward();
              },
            ),
          ),
          
        ),
        bottomNavigationBar: Padding(
            padding: EdgeInsets.only(
                left: edge,right: edge,top: edge,bottom: edge*2
            ),
         child: Column(
           mainAxisSize: MainAxisSize.min,
           children: [
             SubTitleText(text: "powered_by".tr(),color: blue700,),
             Directionality(
                 textDirection: TextDirection.ltr,
                 child: Container(
                   margin: EdgeInsets.only(top: edge/4),
                   padding: EdgeInsets.symmetric(horizontal: edge*0.5,vertical: edge/4),
                   decoration: BoxDecoration(
                     color: blue50,
                     borderRadius: BorderRadius.circular(radius)
                   ),
                   child: Row(
                     mainAxisSize: MainAxisSize.min,
                     children: [
                       SvgPicture.asset(Assets.svgsGpsLogo,width: 40.w,),
                       SizedBox(width: 6,),
                       SubTitleText(text: "Education",color: gPSsColor,fontSize: 15,),
                     ],
                   ),
                 )
             )
           ],
         ),
         // child: SvgPicture.asset(Assets.bottomLogo),
        ),
      ),
    );
  }

  Future<bool?> _showExitDialog(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PressScale(
              onTap: () => Navigator.of(context).pop(),
              child: SvgPicture.asset(
                Assets.svgsCloseIcon,
                height: 18,
                width: 18,
              ),
            ),
            SizedBox(height: edge * 0.8),
            TitleText(
              text: "exit_app".tr(),
              align: TextAlign.start,
              fontSize: 24,
              color: mainRedColor,
            ),
          ],
        ),
        content: SubTitleText(
          text: "exit_app_message".tr(),
          align: TextAlign.start,
          color: blue800,
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: GoButton(
                  fun: () => Navigator.of(context).pop(false),
                  titleKey: "cancel".tr(),
                  btColor: secBlueColor,
                  textColor: mainBlueColor,
                ),
              ),
              SizedBox(width: edge * 0.5),
              Expanded(
                child: GoButton(
                  fun: () => Navigator.of(context).pop(true),
                  titleKey: "exit".tr(),
                  btColor: mainRedColor,
                  textColor: whiteColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _handleAppInfoState(BuildContext context, AppInfoStatus state) async {
    // Ensure onboarding status is loaded
    if (_isSeen == null) {
      await _loadOnboardingStatus();
    }
    state.whenOrNull(
      loading: () {
        isLoading = true;
      },
      success: (response) => _handleSuccess(response,context),
      error: (error) => _handleError(error,context),
      appStatus: () => _handleAppStatus(),
      appVersion: (type) => _handleAppVersion(type,context),
      userBan: () => NavigationService.handleLogout,
    );
  }


  void _handleSuccess(dynamic response, BuildContext con)async {
   // await Future.delayed(Duration(seconds: 5));

    isLoading = false;
    hasNavigated = true;



    if (controller.status == AnimationStatus.completed) {
      if(!con.mounted)return;
      executeAfterAnimation(response,con);
    } else {
      void listener(AnimationStatus status) {
        if (status == AnimationStatus.completed) {
          controller.removeStatusListener(listener);
          executeAfterAnimation(response,con);
        }
      }

      controller.addStatusListener(listener);
    }
  }
  void executeAfterAnimation(dynamic response, BuildContext con) {
    if (!mounted) return;

    if (response?.offer == null) {
      nextPage(_isSeen, context);
    } else {
      _handleOffer(response.offer, con);
    }
  }
  void _handleOffer(OfferModel? offer, BuildContext con) {
    final args = SuccessScreenArguments(
      headTitle: "offer_hint".tr(),
      title: offer?.key?.getNameByContext(context),
      subtitle: offer?.description?.getNameByContext(context)??'',
      lottieUrl: Assets.lottieFilesOffer,
      buttonText: "get_the_offer".tr(),
      secondButtonFun: () => nextPage(_isSeen, con),
      secondButtonText: "skip".tr(),
      fun: () => _handleOfferAction(offer,con),
    );

    if (mounted) {
      context.pushNamedAndRemoveUntil(
        Routes.successScreen,
        arguments: args,
        predicate: false,
          slideDirection: SlideDirection.bottomToTop
      );
    }
  }

  Future<void> _handleOfferAction(OfferModel? offer,BuildContext con) async {
    if (offer == null) return;

    if (!offer.isInternal!) {
      final Uri url = Uri.parse(offer.link ?? "");
      try {
        await launchUrl(url);
      } catch (e) {
        if (con.mounted) {
          con.showErrorToast("can't open this link");
        }
      }
    }
    else {
      if (offer.type == 'screen') {
        con.pushNamed(offer.link ?? "");
      }
      else if (offer.type == 'link' || offer.type == 'webview') {

        con.pushNamed(
          Routes.offerWebView,
          arguments: {
            'url': offer.link,
            'title': "get_the_offer".tr(),
          },
        );
      } else {
        nextPage(_isSeen, con);
      }
    }
  }

  void _handleError(String error,BuildContext con) {
    isLoading = false;
    hasNavigated = true;

    final SuccessScreenArguments arguments = error == "offline"
        ? SuccessScreenArguments(
      headTitle: "offline_title".tr(),
      title: "offline_hint".tr(),
      subtitle: "offline_description".tr(),
      lottieUrl: Assets.lottieFilesAccountBan,
      buttonText: "retry".tr(),
      fun: () => con.pushNamedAndRemoveUntil(
        Routes.splashScreen,
        predicate: false,
      ),
    )
        : SuccessScreenArguments(
      headTitle: "app_state_title".tr(),
      title: "app_state_hint".tr(),
      subtitle: "app_state_description".tr(),
      lottieUrl: Assets.lottieFilesAccountBan,
      buttonText: "exit_".tr(),
      fun: ()=>SystemNavigator.pop(),
    );

    if (mounted) {
      context.pushNamedAndRemoveUntil(
        Routes.successScreen,
        predicate: false,
        arguments: arguments,
          slideDirection: SlideDirection.bottomToTop
      );
    }
  }

  void _handleAppStatus() {
    isLoading = false;
    hasNavigated = true;

    final arguments = SuccessScreenArguments(
      headTitle: "app_state_title".tr(),
      title: "app_state_hint".tr(),
      subtitle: "app_state_description".tr(),
      lottieUrl: Assets.lottieFilesAccountBan,
      buttonText: "technical_support_call".tr(),
      fun: callTechnicalSupport,
    );

    if (mounted) {
      context.pushNamedAndRemoveUntil(
        Routes.successScreen,
        predicate: false,
        arguments: arguments,
          slideDirection: SlideDirection.bottomToTop
      );
    }
  }

  void _handleAppVersion(String type,BuildContext con) {
    isLoading = false;
    hasNavigated = true;

    final SuccessScreenArguments arguments = type == "major"
        ? SuccessScreenArguments(
      headTitle: "major_update_title".tr(),
      title: "major_update_hint".tr(),
      subtitle: "major_update_description".tr(),
      lottieUrl: Assets.lottieFilesMajorUpdate,
      buttonText: "update_now".tr(),
      fun: openAppStorePage,
    )
        : SuccessScreenArguments(
      headTitle: "normal_update_title".tr(),
      title: "normal_update_hint".tr(),
      subtitle: "normal_update_description".tr(),
      lottieUrl: Assets.lottieFilesNormalUpdate,
      buttonText: "update_now".tr(),
      secondButtonText: 'later'.tr(),
      secondButtonFun: () => _navigateBasedOnLoginStatus(con),
      fun: openAppStorePage,
    );

    if (mounted) {
      context.pushNamedAndRemoveUntil(
        Routes.successScreen,
        predicate: false,
        arguments: arguments,
          slideDirection: SlideDirection.bottomToTop
      );
    }
  }



  void _navigateBasedOnLoginStatus(BuildContext con) {

    if (UserUtilities().isAuthenticated) {
      con.pushNamedAndRemoveUntil(Routes.landingScreen, predicate: false);
    } else {
      con.pushNamedAndRemoveUntil(Routes.onBoarding, predicate: false);
    }
  }

  Future<void> callTechnicalSupport() async {
    final Uri telUri = Uri(scheme: 'tel', path: technicalSupportPhone);
    await launchUrl(telUri);
  }

  Future<void> openAppStorePage() async {
    final androidUrl = Uri.parse(
      "https://play.google.com/store/apps/details?id=$androidAppPackageName",
    );
    final iosUrl = Uri.parse("https://apps.apple.com/app/$iosAppId");

    final url = Platform.isAndroid ? androidUrl : iosUrl;
    await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  void nextPage(String? isSeen, BuildContext con) {

    if (UserUtilities().isAuthenticated) {

    con.pushNamedAndRemoveUntil(Routes.landingScreen, predicate: false);
    } else {
      debugPrint("isSeen $isSeen}");
      if (isSeen == "seen") {
        con.pushNamedAndRemoveUntil(Routes.loginScreen, predicate: false);
      } else {

        con.pushNamedAndRemoveUntil(Routes.onBoarding, predicate: false);
      }
    }
  }
}