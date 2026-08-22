import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/device_utilities.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/constants/dimensions_constants.dart';
import '../../../../../core/helpers/user_utilities.dart';
import '../../../../../core/mixins/coin_animation_mixin.dart';
import '../../../../../core/theming/managers/color_manager.dart';
import '../../../../../core/theming/widgets/login_bottom_sheet.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import '../../../../../generated/assets.dart';
import '../../../../weekly_competition/ui/weekly_competition_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class PointsAndTasksCard extends StatefulWidget {
  const PointsAndTasksCard({
    required this.pointsContainerKey,
    super.key,
    required this.coinAnimationMixin,
    required this.weeklyCompetitionCount,
  });

  final GlobalKey pointsContainerKey;
  final CoinAnimationMixin coinAnimationMixin;
  final int weeklyCompetitionCount;

  @override
  State<PointsAndTasksCard> createState() => _PointsAndTasksCardState();
}

class _PointsAndTasksCardState extends State<PointsAndTasksCard> {
  @override
  Widget build(BuildContext context) {
    final isTablet = DeviceUtilities().isTablet(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: edge),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: PressScale(
                onTap: () {
                  // showModalBottomSheet<String>(
                  //   context: context,
                  //   isScrollControlled: true,
                  //   backgroundColor: Colors.transparent,
                  //   builder: (_) => ChooseSubjectGift(),
                  // );
                  // if (UserUtilities().isAuthenticated) {
                  //   triggerCoinAnimation(10,widget.pointsContainerKey);
                  // } else {
                  //   loginBottomSheet(context);
                  // }
                  // showPointAlert(
                  //   context: context,
                  //   pointsCount: 5,
                  //   coinAnimationMixin: widget.coinAnimationMixin,
                  //   pointsContainerKey: widget.pointsContainerKey,
                  // );
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: edge * 0.5),
                  decoration: BoxDecoration(
                    color: blue50,
                    borderRadius: BorderRadius.circular(radiusInner),
                  ),
                  child: Row(
                    children: [
                      Transform.flip(
                        flipX: !(context.locale.languageCode == "ar"),
                        key: widget.pointsContainerKey,
                        child: SvgPicture.asset(Assets.svgsPoints),
                      ),
                      SizedBox(width: edge * 0.5),
                      // Use ValueListenableBuilder to listen to points changes
                      ValueListenableBuilder<int>(
                        valueListenable: UserUtilities().pointsNotifier,
                        builder: (context, points, child) {
                          final pointsText = TitleText(
                            text: points.toString(),
                            fontSize: 28,
                            color: mainBlueColor,
                          );

                          final labelText = TitleText(
                            text: "point".tr(),
                            fontSize: 15,
                            color: mainBlueColor,
                          );

                          return isTablet
                              ? Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    pointsText,
                                    const SizedBox(width: 8),
                                    labelText,
                                  ],
                                )
                              : Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [pointsText, labelText],
                                );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(width: edge * 0.4),
            Expanded(
              child: PressScale(
                onTap: () {
                  if (UserUtilities().isAuthenticated) {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,

                      // Make background transparent
                      builder: (context) {
                        return WeeklyCompetitionSheet();
                      },
                    );
                  } else {
                    loginBottomSheet(context);
                  }
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: edge * 0.5),
                  decoration: BoxDecoration(
                    color: blue50,
                    borderRadius: BorderRadius.circular(radiusInner),
                  ),
                  child: Row(
                    children: [
                      Transform.flip(
                        flipX: !(context.locale.languageCode == "ar"),
                        child: SvgPicture.asset(Assets.svgsDailyTasks),
                      ),
                      SizedBox(width: edge * 0.5),
                      Expanded(
                        child: TitleText(
                          text: "daily_tasks".tr(),
                          fontSize: 15,
                          color: mainBlueColor,
                          maxLine: 2,
                          align: TextAlign.start,
                        ),
                      ),
                      SizedBox(width: edge * 0.5),
                      if (widget.weeklyCompetitionCount > 0)
                        Container(
                          padding: const EdgeInsets.all(5),
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 20,
                            minHeight: 20,
                          ),
                          child: TitleText(
                            text: widget.weeklyCompetitionCount.toString(),
                            align: TextAlign.center,
                            fontSize: 12,
                            color: whiteColor,
                          ),
                        ),
                      SizedBox(width: edge * 0.5),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
