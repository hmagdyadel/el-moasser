import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/device_utilities.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/profile_image_widget.dart';
import '../../../../core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class ChildSubjectAppbar extends StatelessWidget
    implements PreferredSizeWidget {
  const ChildSubjectAppbar({
    this.title,
    this.centerTitle,
    this.backBt = false,
    this.x = false,
    this.backGroundColor,
    this.isQuestion,
    super.key,
  });

  final String? title;
  final bool backBt;
  final bool x;
  final bool? centerTitle;
  final Color? backGroundColor;
  final bool? isQuestion;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: TitleText(text: title ?? "", fontSize: 16, color: blue800),
      centerTitle: centerTitle ?? false,
      leadingWidth: DeviceUtilities().isTablet(context) ? 90 : 70,

      leading: backBt
          ? Row(
              children: [
                SizedBox(width: edge),
                PressScale(
                  onTap: () => context.pop(),
                  child: Container(
                    width: 40.w,
                    height: 40.h,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: blue50,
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
            )
          : null,

      actions: [
        SizedBox(width: edge),

        Material(
          shape: const CircleBorder(),
          color: mainBlueColor, // BORDER COLOR
          child: Padding(
            padding: const EdgeInsets.all(2), // BORDER WIDTH
            child: ClipOval(
              child: SizedBox(
                width: 40.w,
                height: 40.h,
                child: ValueListenableBuilder(
                  valueListenable: UserUtilities().activeChildNotifier,
                  builder: (context, activeChild, _) {
                    final displayUser = activeChild ?? UserUtilities().userDataForActiveAccount;
                    return profileImageWidget(
                      displayUser?.profileImage ?? "",
                      isMale: displayUser?.gender == GenderTypeEnum.male.name,
                    );
                  },
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: edge),
      ],
      iconTheme: IconThemeData(color: mainBlueColor),
      backgroundColor: backGroundColor ?? mainBlueColor,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(58.h);
}
