import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';

class EmptyNotifications extends StatelessWidget {
  final VoidCallback? onBackToHome;

  const EmptyNotifications({super.key, this.onBackToHome});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width.w,
      height: height.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(Assets.svgsNoNotifications),
          SizedBox(height: edge),
          TitleText(
            text: "no_notifications".tr(),
            fontSize: 16,
            color: blue700,
          ),
          SizedBox(height: edge * 1.5),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: edge),
            child: SizedBox(
              width: 300,
              child: SubTitleText(
                text: "no_notifications_message".tr(),
                fontSize: 16,
                color: blue500,
                maxLines: 2,
              ),
            ),
          ),
          SizedBox(height: edge * 2),
          GoButton(
            fun: onBackToHome ?? () => context.pop(),
            titleKey: "back_to_home".tr(),
            btColor: secBlueColor,
            textColor: mainBlueColor,
            w: 160.w,
          ),
        ],
      ),
    );
  }
}
