import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/services/navigation_service.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../constants/dimensions_constants.dart';
import '../managers/color_manager.dart';
import 'go_button.dart';
import 'subtitle_text.dart';
import 'title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

void loginBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (_) {

      Widget buildFeature(String text) {
        return Padding(
          padding: EdgeInsets.only(bottom: edge / 2),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: SvgPicture.asset(
                  Assets.svgsRightOrangeIcon,
                  width: 18,
                  height: 18,
                  colorFilter: ColorFilter.mode(
                    mainBlueColor,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              SizedBox(width: edge / 4),
              Expanded(
                child: SubTitleText(
                  text: text,
                  align: TextAlign.start,
                ),
              ),
            ],
          ),
        );
      }

      return Container(
        padding: EdgeInsets.all(edge),
        width: width.w,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: 0.60 * height.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              TitleText(
                text: "login".tr(),
                fontSize: 18,
                color: mainBlueColor,
              ),

              SizedBox(height: edge * 0.8),

              Container(
                padding: EdgeInsets.all(edge / 2),
                decoration: BoxDecoration(
                  color: blue50,
                  borderRadius: BorderRadius.circular(radiusInput),
                ),
                child: Column(
                  children: [
                    buildFeature("learning_videos".tr()),
                    buildFeature("general_library".tr()),
                    buildFeature("big_collection".tr()),
                  ],
                ),
              ),

              SizedBox(height: edge * 0.8),

              GoButton(
                fun: ()=>NavigationService.handleLogout(),
                titleKey: "login".tr(),
              ),

              SizedBox(height: edge),

              PressScale(
                onTap: ()=>NavigationService.handleLogout(),
                child: Center(
                  child: TitleText(
                    text: "register".tr(),
                    fontSize: 16,
                    color: blue800,
                  ),
                ),
              ),

              SizedBox(height: edge * 1.5),
            ],
          ),
        ),
      );
    },
  );
}

