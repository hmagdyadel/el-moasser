import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

AppBar lessonContentAppBar(BuildContext context, String name, {GlobalKey? pointsContainerKey}) {
  return AppBar(
    title: TitleText(text: name, color: mainBlueColor, fontSize: 17),
    leading: Row(
      children: [
        SizedBox(width: edge),
        PressScale(
          onTap: () => context.pop(),
          child: Container(
            width: 40.w,
            height: 40.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: blue50, shape: BoxShape.circle),
            child: Icon(Icons.arrow_back_ios_new_outlined, color: mainBlueColor, size: 20),
          ),
        ),
      ],
    ),
    centerTitle: false,
    leadingWidth: width.w > 700 ? 150 : 70,
    actions: [
      // Use ValueListenableBuilder to listen to points changes
      if ((UserUtilities().loginData?.userData.userType != UserTypeEnum.parent.name || UserUtilities().isActingAsChild)&&
  UserUtilities().loginData?.userData.userType != UserTypeEnum.teacher.name)
        ValueListenableBuilder<int>(
          valueListenable: UserUtilities().pointsNotifier,
          builder: (context, points, child) {
            final displayPoints = UserUtilities().activeChildForParent?.points ?? points;
            return Container(
              key: pointsContainerKey,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              margin: EdgeInsets.symmetric(horizontal: edge),
              decoration: BoxDecoration(
                color: blue900.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(keyboardRadius),
              ),
              child: Row(
                children: [
                  TitleText(text: displayPoints.toString(), fontSize: 18, color: blue900),
                  const SizedBox(width: 8),
                  SvgPicture.asset(Assets.svgsStars),
                ],
              ),
            );
          },
        ),
    ],
  );
}
