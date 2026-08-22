import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/device_utilities.dart';
import '../../../../core/helpers/storage_utilities.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class AnimatedButton extends StatelessWidget {
  const AnimatedButton({this.bigSize = false, this.onTap, super.key});

  final bool? bigSize;
  final Function? onTap;

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: () {
        if (onTap != null) {
          onTap!();
        }
        if (bigSize == true) {
          StorageUtilities.setString("onBoarding", "seen");
        }
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 500),
        width: bigSize! ? 230.w :DeviceUtilities().isTablet(context)?60: 55,
        // Expands width when loading
        height: DeviceUtilities().isTablet(context)?60: 55,
        decoration: BoxDecoration(
          color: mainBlueColor,
          borderRadius: BorderRadius.circular(radiusInput),
        ),
        alignment: Alignment.center,
        child: AnimatedSwitcher(
          duration: Duration(milliseconds: 300),
          child: Center(
            child: bigSize!
                ? FittedBox(
              fit: BoxFit.scaleDown,
                  child: TitleText(
                      text: "start_your_learning_journey".tr(),
                      color: whiteColor,
                      fontSize: 16,
                    ),
                )
                : Transform.rotate(
                    angle: context.locale.languageCode=="ar" ? 0:3.14 ,
                    child: SvgPicture.asset(
                      Assets.svgsGoArrow,
                    ),
                  ),
            // SvgPicture.asset(goArrow,),
          ),
        ),
      ),
    );
  }
}
