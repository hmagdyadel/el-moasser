import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/storage_utilities.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../data/models/gamification_model.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';
import 'package:el_moasser_app/core/theming/widgets/animated_progress.dart';

class ProfileScoreWidget extends StatelessWidget {
  final GamificationModel? gamification;

  /// Shimmers the three score tiles while the gamification data is still
  /// being fetched, so the row doesn't flash "soon" before the real values.
  final bool isLoading;

  const ProfileScoreWidget({super.key, this.gamification, this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    final bool isGuest = !UserUtilities().isAuthenticated;
    final bool isArabic = context.locale.languageCode == 'ar';

    final int? currentDay = gamification?.streaks.currentDay;
    final int? myRank = gamification?.rankings.myRank;
    return Skeletonizer(
      enabled: isLoading,
      effect: const ShimmerEffect(baseColor: blue50, highlightColor: blue100),
      child: _buildRow(context, isGuest, isArabic, currentDay, myRank),
    );
  }

  Widget _buildRow(
    BuildContext context,
    bool isGuest,
    bool isArabic,
    int? currentDay,
    int? myRank,
  ) {
    return LayoutBuilder(
        builder: (context,constraints) {
          final double totalWidth = constraints.maxWidth;
          final double spacing = edge / 2;

          final double itemWidth = (totalWidth - spacing * 2) / 3;

          // Build the animated counters only once the shimmer lifts, so the
          // count-up animation plays as the real values are revealed.
          final dynamic dailyEntryScore = (currentDay != null && !isLoading)
              ? AnimatedCounter(
                  value: currentDay,
                  animateOnInit: false,
                  builder: (context, value) => TitleText(
                    text: value.toString(),
                    color: blue800,
                    fontSize: 18,
                  ),
                )
              : "soon".tr();

          final dynamic pointsScore = !isLoading
              ? ValueListenableBuilder<int>(
                  valueListenable: UserUtilities().pointsNotifier,
                  builder: (context, points, _) => AnimatedCounter(
                    value: points,
                    animateOnInit: false,
                    builder: (context, value) => TitleText(
                      text: value.toString(),
                      color: blue800,
                      fontSize: 18,
                    ),
                  ),
                )
              : "soon".tr();

          final dynamic rankingScore = (myRank != null && !isLoading)
              ? AnimatedCounter(
                  value: myRank,
                  animateOnInit: false,
                  builder: (context, value) => TitleText(
                    text: '#$value',
                    color: blue800,
                    fontSize: 18,
                  ),
                )
              : "soon".tr();

          return Row(
            children: [
              scoreContainer(
                Assets.svgsFireIcon,
                "daily_enter".tr(),
                dailyEntryScore,
                itemWidth: itemWidth,
                isGuest: isGuest,
                onTap: isGuest || isLoading
                    ? null
                    : () => context.pushNamed(
                  Routes.streaksScreen,
                  arguments: gamification?.streaks,
                    slideDirection: .bottomToTop
                ),
              ),
              SizedBox(width: edge / 3),
              scoreContainer(
                Assets.svgsStarIcon,
                "the_points".tr(),
                pointsScore,
                isGuest: isGuest,
                itemWidth: itemWidth,
                onTap: isGuest || isLoading ? null : () => context.pushNamed(Routes.pointsScreen, slideDirection: .bottomToTop),
              ),
              SizedBox(width: edge / 3),
              scoreContainer(
                Assets.svgsScoreOrder,
                "local_ranking".tr(),
                rankingScore,
                badgeIcon: isLoading ? null : (myRank != null ? badgeString('#$myRank') : null),
                isRtl: isArabic,
                isGuest: isGuest,
                itemWidth: itemWidth,
                onTap: isGuest || isLoading
                    ? null
                    : () => context.pushNamed(
                  Routes.rankingScreen,
                  arguments: gamification?.rankings,
                  slideDirection: .bottomToTop
                ),
              ),
            ],
          );
        }
    );
  }

  Future<int> getDailyCounts() async {
    String savedValue = await StorageUtilities.getString("dailyCounts") ?? "1";

    //String savedValue = await AppUtilities().getSavedString("dailyCounts", "1");
    return int.tryParse(savedValue) ?? 1;
  }
}
String? badgeString(String rank){
  switch (rank){
    case "#1":
      return Assets.svgsGoldLeader;
    case "#2":
      return Assets.svgsBronzeLeader;
    case "#3":
      return Assets.svgsSilverLeader;
      default:
      return null;
  }


}
Widget scoreContainer(
    String icon,
    String text,
    dynamic score, {
      required double itemWidth,
      String? badgeIcon,
      bool isRtl = false,
      bool isGuest = false,
      VoidCallback? onTap,
    }) {
  return PressScale(
    onTap: onTap,
    child: Stack(
      children: [
        Container(
          width: itemWidth,
          height: 110.h,
          decoration: BoxDecoration(
            color: isGuest ? blue100 : blue50,
            borderRadius: BorderRadius.circular(radius),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(height: edge / 2),
              Skeleton.leaf(
                child: SvgPicture.asset(icon, height: 30, width: 30),
              ),
              SubTitleText(text: text),
              if (isGuest)
                SvgPicture.asset(Assets.svgsProfileLock)
              else if (score is Widget)
                score
              else
                TitleText(text: score.toString(), color: blue800, fontSize: 18),
              SizedBox(height: edge / 2),
            ],
          ),
        ),
        if (badgeIcon != null && !isGuest)
          Positioned(
            top: 8,
            left: isRtl ? 3 : null,
            right: isRtl ? null : 3,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: isRtl ? Radius.circular(radius) : Radius.zero,
                topRight: isRtl ? Radius.zero : Radius.circular(radius),
              ),
              child: SvgPicture.asset(

                  badgeIcon),
            ),
          ),
      ],
    ),
  );
}