import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/full_screen_image_viewer.dart';
import '../../../../core/theming/widgets/profile_image_widget.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import 'qr_dialog.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class GuestProfileCard extends StatelessWidget {
  const GuestProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: () {
        context.pushNamedAndRemoveUntil(Routes.loginScreen, predicate: false);
      },
      child: Container(
        decoration: BoxDecoration(
          color: mainBlueColor,
          borderRadius: BorderRadius.circular(radius),
        ),
        padding: EdgeInsets.all(edge * 0.9),
        child: Column(
          children: [
            Row(
              children: [
                PressScale(
                  onTap: () {
                    final imgUrl = UserUtilities().userDataForActiveAccount?.profileImage ?? "";
                    final isMale = UserUtilities().userDataForActiveAccount?.gender == GenderTypeEnum.male.name;
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FullScreenImageViewer(
                          imageUrl: imgUrl,
                          heroTag: 'guest_profile_avatar',
                          fallbackWidget: profileImageWidget(
                            imgUrl,
                            isMale: isMale,
                          ),
                        ),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(2), // BORDER WIDTH
                    child: ClipOval(
                      child: SizedBox(
                        width: 44,
                        height: 44,
                        child: profileImageWidget(
                          UserUtilities().userDataForActiveAccount?.profileImage ?? "",
                          isMale: UserUtilities().userDataForActiveAccount?.gender==GenderTypeEnum.male.name
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: edge * 0.7),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SubTitleText(
                      text: "welcome".tr(),
                      fontSize: 14,
                      color: whiteColor,
                    ),
                    Row(
                      children: [
                        TitleText(
                          text: "press_to_login".tr(),
                          fontSize: 18,
                          color: whiteColor,
                        ),
                      ],
                    ),
                  ],
                ),
                Spacer(),
                PressScale(
                  onTap: () {
                    showQrBottomSheet(context);
                  },
                  child: Transform.rotate(
                    angle: !(context.locale.languageCode == "ar") ? 3.14 : 0,
                    child: SvgPicture.asset(
                      Assets.svgsBigArrowLeft,
                      colorFilter: ColorFilter.mode(
                        whiteColor,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: edge * 0.7),
            Container(
              padding: EdgeInsets.all(edge * 0.6),
              decoration: BoxDecoration(
                color: whiteColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(radiusInput),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: SubTitleText(
                      text: "press_to_login_hint".tr(),
                      fontSize: 14,
                      color: whiteColor,
                      align: .start,
                    ),
                  ),
                  SvgPicture.asset(Assets.svgsGuestCard),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
