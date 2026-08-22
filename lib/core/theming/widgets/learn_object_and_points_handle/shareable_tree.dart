import 'package:easy_localization/easy_localization.dart' as easy;
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/services/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../generated/assets.dart';
import '../../../helpers/user_utilities.dart';
import '../../managers/color_manager.dart';
import '../subtitle_text.dart';
import '../title_text.dart';
import 'shareable_avatar.dart';
import 'shareable_constants.dart';

Widget buildShareableTree({required int points, required bool isRtl}) {
  final personName = UserUtilities().displayName;
  final gradeName =
      UserUtilities().userDataForActiveAccount?.grade?.descriptions
          ?.getNameByContext(NavigationService.navigatorKey.currentContext!) ??
      '';
  final imageUrl = UserUtilities().userDataForActiveAccount?.profileImage ?? '';

  return MediaQuery(
    // Provides MediaQuery so TitleText / SubTitleText work correctly
    data: const MediaQueryData(
      size: Size(ShareableConstants.canvasSize, ShareableConstants.canvasSize),
    ),
    child: Material(
      color: Colors.transparent,
      child: SizedBox(
        width: ShareableConstants.canvasSize,
        height: ShareableConstants.canvasSize,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // 1. Background SVG
            SvgPicture.asset(
              Assets.svgsSuccess,
              width: ShareableConstants.canvasSize,
              height: ShareableConstants.canvasSize,
              fit: BoxFit.cover,
            ),

            // 2. Blue container
            Positioned(
              top: ShareableConstants.containerTop,
              left: ShareableConstants.containerLeft,
              child: Container(
                width: ShareableConstants.containerW,
                height: ShareableConstants.containerH,
                decoration: BoxDecoration(
                  color: mainBlueColor,
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            // 3. Point box SVG
            Positioned(
              top: ShareableConstants.pointBoxTop,
              left: ShareableConstants.pointBoxLeft,
              child: SvgPicture.asset(
                Assets.svgsPointBox,
                width: ShareableConstants.pointBoxSize,
                height: ShareableConstants.pointBoxSize,
                fit: BoxFit.contain,
              ),
            ),

            // 4. Avatar circle — center aligned to pointBox bottom edge
            Positioned(
              top: ShareableConstants.avatarTop,
              left: ShareableConstants.avatarLeft,
              child: Container(
                width: ShareableConstants.avatarSize,
                height: ShareableConstants.avatarSize,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.fromBorderSide(
                    BorderSide(color: Colors.white, width: 2),
                  ),
                ),
                child: ClipOval(
                  child: buildAvatarContent(
                    imageUrl: imageUrl,
                    size: ShareableConstants.avatarSize,
                  ),
                ),
              ),
            ),

            // 5. Person name — below avatar, inside blue container
            Positioned(
              top: ShareableConstants.nameTop,
              left: ShareableConstants.containerLeft,
              width: ShareableConstants.containerW,
              child: TitleText(
                text: personName,
                color: whiteColor,
                fontSize: 16,
                maxLine: 1,
              ),
            ),

            // 6. Grade — below name, inside blue container
            Positioned(
              top: ShareableConstants.gradeTop,
              left: ShareableConstants.containerLeft,
              width: ShareableConstants.containerW,
              child: SubTitleText(
                text: gradeName,
                color: whiteColor,
                fontSize: 14,
              ),
            ),

            // 7. Title — "claim_points_title"
            Positioned(
              top: ShareableConstants.textTop,
              left: 0,
              right: 0,
              child: TitleText(
                text: easy.tr('claim_points_title', args: [points.toString()]),
                color: blue800,
                fontSize: 20,
                maxLine: 2,
              ),
            ),

            // 8. Subtitle — "claim_points_hint"
            Positioned(
              top: ShareableConstants.subtitleTop,
              left: 16,
              right: 16,
              child: SubTitleText(
                text: easy.tr('claim_points_hint', args: [points.toString()]),
                color: blue500,
                fontSize: 14,
              ),
            ),

            // 9. Branding row — pinned 20px from bottom, centered
            //    AR: "app"         [wordSVG] "interactive"
            //    EN: "interactive" [wordSVG] "app"
            Positioned(
              bottom: 20,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TitleText(
                    text: isRtl ? 'app'.tr() : 'interactive'.tr(),
                    color: mainBlueColor,
                    fontSize: 18,
                  ),
                  const SizedBox(width: 2),
                  SvgPicture.asset(
                    isRtl ? Assets.svgsWordAr : Assets.svgsWordEn,
                  ),
                  const SizedBox(width: 2),
                  TitleText(
                    text: isRtl ? 'interactive'.tr() : 'app'.tr(),
                    color: mainBlueColor,
                    fontSize: 18,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
