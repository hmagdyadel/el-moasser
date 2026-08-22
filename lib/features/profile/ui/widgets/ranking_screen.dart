import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/profile_image_widget.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/x_button.dart';
import '../../../../generated/assets.dart';
import '../../data/models/gamification_model.dart';
import 'shareable_ranking_widget.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class RankingScreen extends StatelessWidget {
  final RankingsModel? rankings;

  const RankingScreen({super.key, this.rankings});

  String? _badgeForRank(int rank) {
    switch (rank) {
      case 1:
        return Assets.svgsGoldLeader;
      case 2:
        return Assets.svgsBronzeLeader;
      case 3:
        return Assets.svgsSilverLeader;
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cardPadding = edge * 0.8 * 2;
    final cardContentHeight = 44.0 + edge * 0.2 + 20 + 18.0;
    final cardHeight = cardPadding + cardContentHeight;
    final user = UserUtilities().userDataForActiveAccount;

    final topUsers = (rankings?.users ?? []).where((u) => u.rank <= 3).toList()
      ..sort((a, b) => a.rank.compareTo(b.rank));

    final myRankUser = rankings?.users.firstWhere(
      (u) => u.rank == rankings?.myRank,
      orElse: () => RankingUserModel(
        id: '',
        name: UserUtilities().displayName,
        profileImage: user?.profileImage,
        gradeName: user?.grade?.code ?? '',
        rank: rankings?.myRank ?? 0,
        totalDegree: user?.points ?? 0,
      ),
    );

    return Scaffold(
      backgroundColor: mainBlueColor,
      body: Column(
        children: [
          // ── Header ───────────────────────────────────────────
          Container(
            width: width.w,
            height: 130.h,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(Assets.imagesLoginBackground),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: edge,
                        right: edge,
                        bottom: edge * 0.5,
                        top: edge * 1.5,
                      ),
                      child: XButton(
                        onTap: () => context.pop(),
                        backgroundColor: whiteColor.withValues(alpha: 0.3),
                        iconColor: whiteColor,
                      ),
                    ),
                  ],
                ),
                TitleText(
                  text: "ranking".tr(),
                  fontSize: 30,
                  color: whiteColor,
                ),
              ],
            ),
          ),

          // ── Top 3 ────────────────────────────────────────────
          ...topUsers.map(
            (u) => Padding(
              padding: EdgeInsets.only(bottom: edge * 0.4),
              child: _RankCard(
                rank: '#${u.rank}',
                name: u.name,
                grade: u.gradeName,
                points: u.totalDegree,
                profileImage: u.profileImage,
                isMale: u.gender==GenderTypeEnum.male.name,
                badgeAsset: _badgeForRank(u.rank),
              ),
            ),
          ),

          // ── Filler containers ─────────────────────────────────
          // ── Filler containers + my rank (only when not in top 3) ─────
          if (rankings == null || rankings!.myRank > 3) ...[
            Container(
              height: cardHeight * 0.3,
              margin: EdgeInsets.symmetric(horizontal: edge * 2),
              decoration: BoxDecoration(
                color: whiteColor.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            SizedBox(height: edge * 0.4),
            Container(
              height: cardHeight * 0.2,
              margin: EdgeInsets.symmetric(horizontal: edge * 4),
              decoration: BoxDecoration(
                color: whiteColor.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            SizedBox(height: edge * 0.4),
            if (myRankUser != null)
              _RankCard(
                rank: '#${myRankUser.rank}',
                name: myRankUser.name,
                grade: myRankUser.gradeName,
                points: myRankUser.totalDegree,
                profileImage: myRankUser.profileImage,
                badgeAsset: null,
                isMale: myRankUser.gender==GenderTypeEnum.male.name,
              ),
          ],

          SizedBox(height: edge * 1.5),

          // ── Bottom text ───────────────────────────────────────
          Padding(
            padding: EdgeInsets.symmetric(horizontal: edge),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TitleText(
                      text: "streaks_title".tr(),
                      fontSize: 20,
                      color: whiteColor,
                    ),
                    SizedBox(width: edge * 0.2),
                    SvgPicture.asset(
                      Assets.svgsDailyEntry,
                      width: 28,
                      height: 28,
                    ),
                  ],
                ),
                SizedBox(height: edge * 1.5),
                SubTitleText(text: "ranking_hint".tr(), color: whiteColor),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(
          horizontal: edge * 1.3,
          vertical: edge * 1.2,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: GoButton(
                    fun: () => context.pop(),
                    titleKey: "fantastic".tr(),
                    btColor: whiteColor,
                    textColor: mainBlueColor,
                  ),
                ),
                SizedBox(width: edge * 0.4),
                PressScale(
                  onTap: () async {
                    final myRank = rankings?.myRank ?? 0;
                    final myTotalDegree = myRankUser?.totalDegree ?? 0;
                    XFile imageBytes = await shareableRankingImageWidget(
                      rank: myRank,
                      points: myTotalDegree,
                      isRtl: context.locale.languageCode == 'ar',
                    );
                    SharePlus.instance.share(
                      ShareParams(
                        previewThumbnail: imageBytes,
                        files: [imageBytes],
                      ),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.all(edge * 0.75),
                    decoration: BoxDecoration(
                      color: whiteColor.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(radiusInput),
                    ),
                    child: SvgPicture.asset(
                      Assets.svgsShare,
                      colorFilter: ColorFilter.mode(
                        whiteColor,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RankCard extends StatelessWidget {
  final String rank;
  final String name;
  final String grade;
  final int points;
  final String? profileImage;
  final String? badgeAsset;
  final bool isMale;

  const _RankCard({
    required this.rank,
    required this.name,
    required this.grade,
    required this.points,
    required this.isMale,
    required this.profileImage,
    required this.badgeAsset,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: edge * 0.8,
        vertical: edge * 0.5,
      ),
      margin: EdgeInsets.symmetric(horizontal: edge),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(radiusInput),
      ),
      child: Row(
        children: [
          // ── Avatar ──────────────────────────────────────────
          Material(
            shape: const CircleBorder(),
            color: mainBlueColor,
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: ClipOval(
                child: SizedBox(
                  width: 44,
                  height: 44,
                  child: profileImageWidget(profileImage ?? '',isMale: isMale),
                ),
              ),
            ),
          ),
          SizedBox(width: edge * 0.4),

          // ── Name + Grade ─────────────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                TitleText(text: name, color: mainBlueColor, fontSize: 16),
                SubTitleText(
                  text: grade,
                  fontSize: 14,
                  color: blue600,
                  maxLines: 1,
                ),
              ],
            ),
          ),
          SizedBox(width: edge * 0.4),

          // ── Rank + Points ────────────────────────────────────
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              TitleText(text: rank, color: mainBlueColor, fontSize: 18),
              SubTitleText(
                text: "point_count".tr(args: [points.toString()]),
                fontSize: 14,
                color: blue600,
              ),
            ],
          ),

          // ── Badge ─────────────────────────────────────────────
          if (badgeAsset != null && badgeAsset!.isNotEmpty) ...[
            SizedBox(width: edge * 0.5),
            SvgPicture.asset(badgeAsset!, width: 32, height: 32),
          ],
        ],
      ),
    );
  }
}
