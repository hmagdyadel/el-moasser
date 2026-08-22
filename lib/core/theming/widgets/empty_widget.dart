import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/device_utilities.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';

import '../../../features/landing/logic/landing_cubit.dart';
import '../../constants/dimensions_constants.dart';
import '../../routing/routes.dart';
import '../managers/color_manager.dart';
import 'go_button.dart';
import 'subtitle_text.dart';
import 'title_text.dart';

class EmptyWidget extends StatelessWidget {
  final String iconUrl;
  final String title;
  final String subtitle;
  final bool? haveButton;
  final bool? isLottie;
  final bool? backToHome;
  final String? customButtonLabel;
  final VoidCallback? onCustomButtonTap;
  final Color? customButtonColor;
  final Color? customLabelColor;

  const EmptyWidget({
    super.key,
    required this.iconUrl,
    required this.title,
    this.haveButton = true,
    this.isLottie = false,
    this.backToHome = false,
    required this.subtitle,
    this.customButtonLabel,
    this.onCustomButtonTap,
    this.customButtonColor,
    this.customLabelColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        isLottie! ? SizedBox(height: 200.h, child: Lottie.asset(iconUrl)) : SvgPicture.asset(iconUrl),
        SizedBox(height: edge * 0.5, width: width.w),
        TitleText(text: title, color: blue700, fontSize: 16),
        SizedBox(height: edge * 0.7),
        SizedBox(
          width: DeviceUtilities().isTablet(context)?200.w:270.w,
          child: SubTitleText(text: subtitle, color: blue500),
        ),
        SizedBox(height: edge * 2),
        if (onCustomButtonTap != null && customButtonLabel != null)
          GoButton(
            fun: onCustomButtonTap!,
            titleKey: customButtonLabel!,
            w: width / 2,
            btColor: customButtonColor ?? secBlueColor,
            textColor: customLabelColor ?? mainBlueColor,
          )
        else if (haveButton!)
          GoButton(
            fun: () {
              // Read before popping: the context is gone once this widget's
              // route leaves the stack.
              final landing = context.read<LandingCubit>();

              if (backToHome!) {
                context.pushNamedAndRemoveUntil(Routes.landingScreen, predicate: false);
              } else {
                // Selecting the tab is not enough on a pushed route — the index
                // changed under a screen the user was still looking at, so the
                // button did nothing at all from anywhere deeper than the
                // landing screen (course details, for one). Popping back to the
                // landing screen is a no-op when the empty state is already on
                // it, which is the case this used to be written for.
                Navigator.of(context).popUntil((route) => route.isFirst);
              }
              landing.changeIndex(0);
            },
            titleKey: "back_home".tr(),
            w: width / 2,
            btColor: secBlueColor,
            textColor: mainBlueColor,
          ),
      ],
    );
  }
}


