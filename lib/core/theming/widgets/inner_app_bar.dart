import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/helpers/extensions.dart';
import '../../constants/dimensions_constants.dart';
import '../../helpers/device_utilities.dart';
import '../managers/color_manager.dart';
import 'title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class InnerAppBar extends StatelessWidget implements PreferredSizeWidget {
  const InnerAppBar({
    this.title,
    this.centerTitle,
    this.backBt = false,
    this.x = false,
    this.backGroundColor,
    this.titleColor,
    this.isQuestion,
    this.actions,
    super.key,
  });

  final String? title;
  final Color? titleColor;
  final bool backBt;
  final bool x;
  final bool? centerTitle;
  final Color? backGroundColor;
  final bool? isQuestion;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: TitleText(text: title ?? "", fontSize: 20, color: titleColor ?? mainBlueColor),
      centerTitle: centerTitle ?? false,
      leadingWidth: DeviceUtilities().isTablet(context) ? 90.w : 70,
      actions: actions,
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
                    decoration: BoxDecoration(color: blue50, shape: BoxShape.circle),
                    child: Icon(
                      Icons.arrow_back_ios_new_outlined,
                      color: titleColor ?? mainBlueColor,
                      size: 20,
                    ),
                  ),
                ),
              ],
            )
          : null,

      iconTheme: IconThemeData(color: mainBlueColor),
      backgroundColor: backGroundColor ?? mainBlueColor,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(58.h);
}
