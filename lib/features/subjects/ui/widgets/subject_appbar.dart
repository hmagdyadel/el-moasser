import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/device_utilities.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../data/model/subject_list_response.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

AppBar subjectAppBarAppBar(BuildContext context, SubjectModel? subject,{ GlobalKey? pointKey}) {
  return AppBar(
    toolbarHeight: 80,
    backgroundColor: (subject?.colorCode ?? '#F6F7F9').hexToColor(),
    elevation: 0,

    title: TitleText(
      text: "subject_content_title".tr(),
      color: blue800,
      fontSize: 20,
    ),

    leading: Row(
      children: [
        SizedBox(width: edge),
        PressScale(
          onTap: () => context.pop(),
          child: Container(
            width: 40.w,
            height: 40.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: blue800.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.arrow_back_ios_new_outlined,
              color: mainBlueColor,
              size: 20,
            ),
          ),
        ),
      ],
    ),

    centerTitle: false,
    leadingWidth: DeviceUtilities().isTablet(context) ? 90.w : 70,

    actions: [
      if (subject != null &&UserUtilities().loginData?.userData.userType!=UserTypeEnum.teacher.name&& (UserUtilities().loginData?.userData.userType != UserTypeEnum.parent.name || UserUtilities().isActingAsChild))
        // Use ValueListenableBuilder to listen to points changes
        ValueListenableBuilder<int>(
          valueListenable: UserUtilities().pointsNotifier,
          builder: (context, points, child) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              key: pointKey,
              margin: EdgeInsets.symmetric(horizontal: edge),
              decoration: BoxDecoration(
                color: blue900.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(keyboardRadius),
              ),
              child: Row(
                children: [
                  SvgPicture.asset(Assets.svgsStars),
                  const SizedBox(width: 8),
                  TitleText(
                    text: points.toString(),
                    fontSize: 18,
                    color: blue900,
                  ),
                ],
              ),
            );
          },
        ),
    ],
  );
}
