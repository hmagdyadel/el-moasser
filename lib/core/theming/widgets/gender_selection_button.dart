import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../constants/app_enums.dart';
import '../../../generated/assets.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class GenderSelectionButton extends StatelessWidget {
  final GenderTypeEnum widgetType;
  final String selectedGender;
  final UserTypeEnum userType;
  final Color? selectedItemColor;
  final VoidCallback onTap;

  const GenderSelectionButton({
    super.key,
    required this.widgetType,
    required this.selectedGender,
    required this.userType,
    this.selectedItemColor,
    required this.onTap,
  });

  String get title {

    switch (userType) {
      case UserTypeEnum.student:
        return widgetType == GenderTypeEnum.male
            ? "male"
            : "female";
      case UserTypeEnum.teacher:
        return widgetType == GenderTypeEnum.male
            ? "m_teacher"
            : "f_teacher";

      case UserTypeEnum.parent:
        return widgetType == GenderTypeEnum.male
            ? "father"
            : "mother";
    }
  }

  String get iconAsset {
    switch (userType) {
      case UserTypeEnum.student:
        return widgetType == GenderTypeEnum.male
            ? Assets.svgsMale
            : Assets.svgsFemale;

      case UserTypeEnum.parent:
        return widgetType == GenderTypeEnum.male
            ? Assets.svgsFather
            : Assets.svgsMother;

      case UserTypeEnum.teacher:
        return widgetType == GenderTypeEnum.male
            ? Assets.svgsFather
            : Assets.svgsMother;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSelected =
        selectedGender.toLowerCase() ==
            widgetType.name.toLowerCase();

    return Expanded(
      child: PressScale(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: edge,
            vertical: edge / 2,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radiusInput),
            border: Border.all(
              color: isSelected
                  ? (selectedItemColor ?? mainBlueColor)
                  : blue300,
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 45,
                height: 45,
                clipBehavior: Clip.antiAlias,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: blue100,
                ),
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: SvgPicture.asset(
                    iconAsset,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              SizedBox(width: edge * .6),

              Expanded(
                child: SubTitleText(
                  text: title.tr(),
                  color: isSelected
                      ? (selectedItemColor ?? mainBlueColor)
                      : blue300,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
