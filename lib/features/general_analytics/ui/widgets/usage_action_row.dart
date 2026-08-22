import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/mixins/coin_animation_mixin.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import 'last_studied_activities_bottom_sheet.dart';
import 'usage_calendar_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class UsageActionsRow extends StatelessWidget {
  const UsageActionsRow({
    super.key,
     this.pointsContainerKey,
     this.coinAnimationMixin,
  //  this.onClaimPoints,
  });
  final CoinAnimationMixin? coinAnimationMixin;

  final GlobalKey? pointsContainerKey;
 // final void Function(int earnedPoints)? onClaimPoints;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _UsageActionButton(
              edge: edge,
              radiusInner: radiusInner,
              svgAsset: Assets.svgsDailyUsage,
              label: "usage_table".tr(),
              flipX: !(context.locale.languageCode == "ar"),
              onTap: () {
                //print(UserUtilities().activeChildIdForParent);
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) => UsageCalendarBottomSheet(),
                );
              },
            ),
          ),
          SizedBox(width: edge * 0.4),
          Expanded(
            child: _UsageActionButton(
              edge: edge,
              radiusInner: radiusInner,
              svgAsset: Assets.svgsLastUsage,
              label: "last_activities".tr(),
              flipX: !(context.locale.languageCode == "ar"),
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) => LastStudiedActivitiesBottomSheet(
                    pointsContainerKey: pointsContainerKey,
                    coinAnimationMixin: coinAnimationMixin,
                    // onClaimPoints: onClaimPoints,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _UsageActionButton extends StatelessWidget {
  final double edge;
  final double radiusInner;
  final String svgAsset;
  final String label;
  final bool flipX;
  final VoidCallback onTap;

  const _UsageActionButton({
    required this.edge,
    required this.radiusInner,
    required this.svgAsset,
    required this.label,
    required this.flipX,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: edge * 0.5),
        margin: .only(top:edge),
        decoration: BoxDecoration(
          color: blue50,
          borderRadius: BorderRadius.circular(radiusInner),
        ),
        child: Row(
          children: [
            Transform.flip(flipX: flipX, child: SvgPicture.asset(svgAsset)),
            SizedBox(width: edge * 0.5),
            Expanded(
              child: TitleText(
                text: label,
                fontSize: 15,
                maxLine: 2,
                align: TextAlign.start,
                color: mainBlueColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
