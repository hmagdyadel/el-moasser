
import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/routing/routes.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/drag_handle.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class RegisterBottomSheet extends StatelessWidget {
  const RegisterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: edge,
        right: edge,
        bottom: edge * 2,
        top: edge * 0.5,
      ),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radiusInput * 2),
          topRight: Radius.circular(radiusInput * 2),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const DragHandle(),
          SizedBox(height: edge),
          TitleText(
            text: "choose_account_type".tr(), // You might need to add this to translations
            fontSize: 20,
            color: mainBlueColor,
            align: TextAlign.start,
          ),
          SizedBox(height: edge * 1.5),
          _registerCard(
            context,
            "student_account".tr(), // حساب طالب
            () {
              UserUtilities().registrationUserType=UserTypeEnum.student.name;
              context.pop();
              context.pushNamed(Routes.studentRegisterScreen);
            },
          ),
          SizedBox(height: edge * 0.5),
          _registerCard(
            context,
            "parent_account".tr(), // حساب ولى امر
            () {
              UserUtilities().registrationUserType=UserTypeEnum.parent.name;

              context.pop();
              context.pushNamed(Routes.parentRegisterScreen);
            },
          ),
          SizedBox(height: edge * 0.5),
          _registerCard(
            context,
            "teacher_account".tr(), // حساب معلم
            () {
              context.pop();
              UserUtilities().registrationUserType=UserTypeEnum.teacher.name;

              context.pushNamed(Routes.teacherRegisterScreen);
            },
          ),
          SizedBox(height: edge),
        ],
      ),
    );
  }

  Widget _registerCard(BuildContext context, String text, VoidCallback onTap) {
    return PressScale(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(edge * 0.75),
        decoration: BoxDecoration(
          color: blue50,
          borderRadius: BorderRadius.circular(radiusInput),
        ),
        child: Row(
          children: [
            SubTitleText(text: text, fontSize: 16),
            const Spacer(),
            Transform.rotate(
              angle: !(context.locale.languageCode == "ar") ? 3.14 : 0,
              child: SvgPicture.asset(Assets.svgsArrowLeft),
            ),
          ],
        ),
      ),
    );
  }
}

void showRegisterBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) => const RegisterBottomSheet(),
  );
}
