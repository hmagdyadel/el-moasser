import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/constants/dimensions_constants.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/theming/managers/color_manager.dart';
import '../../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import '../../../../../generated/assets.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class GeneralAnalyticsBanner extends StatelessWidget {
  const GeneralAnalyticsBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: () {
        context.pushNamed(Routes.generalStatistics);
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: edge * 0.6,
          horizontal: edge * 0.6,
        ),
        decoration: BoxDecoration(
          color: secBlueColor,
          borderRadius: BorderRadius.circular(radiusInput),
        ),
        child: Row(
          children: [
            Transform.flip(
              flipX: !(context.locale.languageCode == "ar"),
              child: SvgPicture.asset(Assets.svgsGeneralAnalytics),
            ),
            SizedBox(width: edge * 0.7),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  TitleText(
                    text: "general_analytics".tr(),
                    color: mainBlueColor,
                    fontSize: 16,
                  ),
                  SubTitleText(
                    text: "compare_courses_analytics".tr(),
                    color: blue800,
                    fontSize: 14,
                    align: TextAlign.start,
                  ),
                ],
              ),
            ),
            Transform.flip(
              flipX: !(context.locale.languageCode == "ar"),
              child: SvgPicture.asset(
                Assets.svgsBigArrowLeft,
                colorFilter: ColorFilter.mode(mainBlueColor, BlendMode.srcIn),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
