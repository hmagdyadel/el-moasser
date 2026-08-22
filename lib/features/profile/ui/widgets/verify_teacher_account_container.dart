import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../../login/data/models/login_response.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class VerifyTeacherAccountContainer extends StatelessWidget {
  const VerifyTeacherAccountContainer({super.key, this.userData});

  final UserDataModel? userData;

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: () async {
        await context.pushNamed(Routes.teacherCompleteInformationSettingsScreen);
      },
      child: Container(
        padding: EdgeInsets.all(edge * 0.8),
        decoration: BoxDecoration(
          color: blackColor.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(radiusInput),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TitleText(text: "complete_your_information_now".tr(), color: mainBlueColor, fontSize: 16),
                  SizedBox(height: edge * 0.25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Flexible(
                        child: SubTitleText(
                          text: "complete_your_data".tr(),
                          color: mainBlueColor,
                          align: TextAlign.start,
                          fontSize: 12,
                        ),
                      ),
                      SizedBox(width: edge * 0.15),
                      SvgPicture.asset(Assets.svgsVerified),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
