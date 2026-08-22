import 'package:easy_localization/easy_localization.dart' as easy;
import 'package:el_moasser_app/core/services/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../generated/assets.dart';

import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/learn_object_and_points_handle/shareable_avatar.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import 'shareable_ranking_constants.dart';

Widget buildShareableRankingTree({
  required int rank,
  required bool isRtl,
  required int points,
}) {
  final user = UserUtilities().userDataForActiveAccount;
  final personName = UserUtilities().displayName;
  final gradeName = user?.grade?.descriptions
      ?.getNameByContext(NavigationService.navigatorKey.currentContext!) ??
      '';
  final imageUrl = user?.profileImage ?? '';


  // Determine badge for top 3 ranks
  String? badgeAsset;
  switch (rank) {
    case 1:
      badgeAsset = Assets.svgsGoldLeader;
      break;
    case 2:
      badgeAsset = Assets.svgsBronzeLeader;
      break;
    case 3:
      badgeAsset = Assets.svgsSilverLeader;
      break;
    default:
      badgeAsset = null;
  }

  return MediaQuery(
    data: const MediaQueryData(
      size: Size(
        ShareableRankingConstants.canvasSize,
        ShareableRankingConstants.canvasSize,
      ),
    ),
    child: Material(
      color: Colors.transparent,
      child: SizedBox(
        width: ShareableRankingConstants.canvasSize,
        height: ShareableRankingConstants.canvasSize,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // 1. Background SVG
            SvgPicture.asset(
              Assets.svgsRankingBackground,
              width: ShareableRankingConstants.canvasSize,
              height: ShareableRankingConstants.canvasSize,
              fit: BoxFit.cover,
            ),

            // 2. Top ranking text (e.g., "الترتيب #3" / "Ranking #3")
            Positioned(
              top: ShareableRankingConstants.topTextTop-10,
              left: 0,
              right: 0,
              child: TitleText(
                text: easy.tr('ranking_top_text', args: [rank.toString()]),
                color: mainBlueColor,
                fontSize: 24,
              ),
            ),

            // 3. Ranking columns SVG
            Positioned(
              top: ShareableRankingConstants.columnsTop-5,
              left: ShareableRankingConstants.columnsLeft+35,
              right: ShareableRankingConstants.columnsLeft+35,
              child: SvgPicture.asset(
                Assets.svgsRankingColumns,
                width: ShareableRankingConstants.columnsWidth*0.3,
                height: ShareableRankingConstants.columnsHeight,
                fit: BoxFit.contain,
              ),
            ),

            // 4. Rank card - directly below columns
            Positioned(
              top: ShareableRankingConstants.rankCardTop-25,
              left: ShareableRankingConstants.rankCardLeft,
              child: _buildRankCard(
                rank: rank,
                name: personName,
                grade: gradeName,
                points: points,
                profileImage: imageUrl,
                badgeAsset: badgeAsset,
              ),
            ),

            // 5. Your rank text (e.g., "ترتيبك هو المركز #3")
            Positioned(
              top: ShareableRankingConstants.yourRankTextTop-25,
              left: 16,
              right: 16,
              child: TitleText(
                text: easy.tr('your_rank_text', args: [rank.toString()]),
                color: blue800,
                fontSize: 18,
              ),
            ),

            // 6. Hint text
            Positioned(
              top: ShareableRankingConstants.hintTextTop-25,
              left: 16,
              right: 16,
              child: SubTitleText(
                text: easy.tr('ranking_share_hint'),
                color: blue600,
                fontSize: 14,
              ),
            ),

            // 7. Branding row - pinned from bottom, centered
            Positioned(
              bottom: ShareableRankingConstants.brandingBottom,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // TitleText(
                  //   text: isRtl ? 'app'.tr() : 'interactive'.tr(),
                  //   color: mainBlueColor,
                  //   fontSize: 18,
                  // ),
                  // const SizedBox(width: 2),
                  SvgPicture.asset(
                   Assets. svgsMoasserEmtehan,
                  ),
                  // const SizedBox(width: 2),
                  // TitleText(
                  //   text: isRtl ? 'interactive'.tr() : 'app'.tr(),
                  //   color: mainBlueColor,
                  //   fontSize: 18,
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

// ── Rank Card Builder ─────────────────────────────────────────────────────────

Widget _buildRankCard({
  required int rank,
  required String name,
  required String grade,
  required int points,
  required String profileImage,
  required String? badgeAsset,
}) {
  const edge = ShareableRankingConstants.edge;
  const radiusInput = 10.0;

  return Container(
    width: ShareableRankingConstants.rankCardWidth,
    padding: const EdgeInsets.symmetric(
      horizontal: ShareableRankingConstants.rankCardPaddingH,
      vertical: ShareableRankingConstants.rankCardPaddingV,
    ),
    decoration: BoxDecoration(
      color: mainBlueColor,
      borderRadius: BorderRadius.circular(radiusInput),
    ),
    child: Row(
      children: [
        // Avatar
        Material(
          shape: const CircleBorder(),
          color: mainBlueColor,
          child: Padding(
            padding: const EdgeInsets.all(
              ShareableRankingConstants.avatarBorderWidth,
            ),
            child: ClipOval(
              child: SizedBox(
                width: ShareableRankingConstants.avatarSize,
                height: ShareableRankingConstants.avatarSize,
                child: buildAvatarContent(
                  imageUrl: profileImage,
                  size: ShareableRankingConstants.avatarSize,
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: edge * 0.4),

        // Name + Grade
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              TitleText(
                text: name,
                color: whiteColor,
                fontSize: 16,
              ),
              SubTitleText(
                text: grade,
                fontSize: 14,
                color: whiteColor,
                maxLines: 1,
              ),
            ],
          ),
        ),
        SizedBox(width: edge * 0.4),

        // Rank + Points
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            TitleText(
              text: '#$rank',
              color: whiteColor,
              fontSize: 18,
            ),
            SubTitleText(
              text: easy.tr('point_count', args: [points.toString()]),
              fontSize: 14,
              color: whiteColor,
            ),
          ],
        ),

        // Badge (if top 3)
        if (badgeAsset != null && badgeAsset.isNotEmpty) ...[
          SizedBox(width: edge * 0.5),
          SvgPicture.asset(
            badgeAsset,
            width: 32,
            height: 32,
          ),
        ],
      ],
    ),
  );
}