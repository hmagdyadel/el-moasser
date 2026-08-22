/*import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/string_constants.dart';
import '../../../../core/helpers/app_utilities.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../forget_password/logic/forget_password_cubit.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class ForgetPasswordContainer extends StatelessWidget {
  final Widget child;
  final String? title;

  const ForgetPasswordContainer({super.key, required this.child, this.title});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ForgetPasswordCubit>();
    return Scaffold(
      resizeToAvoidBottomInset: true, // This is key for keyboard handling
      backgroundColor: mainBlueColor,
      appBar: AppBar(
        toolbarHeight: 70.h,
        leadingWidth: width.w > 500 ? 85 : 50,
        backgroundColor: mainBlueColor,
        title: TitleText(
          text: title ?? 'create_account'.tr(),
          color: whiteColor,
          fontSize: 20,
        ),
        centerTitle: true,
        leading: PressScale(
          onTap: () {
            if (cubit.currentStep > 0) {
              cubit.changeStep(cubit.currentStep - 1);
            } else {
              context.pop();
            }
          },
          child: Padding(
              padding: EdgeInsets.symmetric(horizontal: edge * 0.4),
              // Reduced padding to allow more space
              child: Container(
                width: 40.w,
                height: 40.h,
                alignment: Alignment.center,
                decoration:
                BoxDecoration(color: blue50, shape: BoxShape.circle),
                child: !(context.locale.languageCode=="ar")
                    ? SvgPicture.asset(
                  arrowLeft,
                  colorFilter:
                  ColorFilter.mode(mainBlueColor, BlendMode.srcIn),
                  width: 20, // Added explicit width
                  height: 20, // Added explicit height
                )
                    : Transform.rotate(
                  angle: 3.14,
                  child: SvgPicture.asset(
                    arrowLeft,
                    colorFilter:
                    ColorFilter.mode(mainBlueColor, BlendMode.srcIn),
                    width: 20, // Added explicit width
                    height: 20, // Added explicit height
                  ),
                ),
              )),
        ),
      ),
      body: child,
    );
  }
}
*/