import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../profile/data/models/gamification_model.dart';

class StreaksScreen extends StatelessWidget {
  final StreaksModel? streaks;

  const StreaksScreen({super.key, this.streaks});

  @override
  Widget build(BuildContext context) {
    final int currentDay = streaks?.currentDay ?? 0;
    final int inARow = streaks?.inARow ?? 0;
    final List<StreakDayModel> days = streaks?.days ?? [];

    // split into day 7 and days 1-6
    final StreakDayModel? day7 = days.length >= 7 ? days[6] : null;
    final List<StreakDayModel> firstSixDays = days.length >= 6 ? days.sublist(0, 6) : days;

    return Scaffold(
      backgroundColor: mainBlueColor,
      body: Column(
        children: [
          // ── Header ─────────────────────────────────────────────
          Container(
            width: width.w,
            height: 250.h,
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
                      padding: EdgeInsets.symmetric(
                        vertical: edge * 2.5,
                        horizontal: edge,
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
                  text: "daily_enter".tr(),
                  fontSize: 30,
                  color: whiteColor,
                ),
              ],
            ),
          ),

          // ── Days grid ──────────────────────────────────────────
          Padding(
            padding: EdgeInsets.symmetric(horizontal: edge * 1.2),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Column 1: Days 1 & 4
                  Expanded(
                    child: Column(
                      children: [
                        if (firstSixDays.isNotEmpty)
                          DayCard(
                            day: firstSixDays[0],
                            currentDay: currentDay,
                            isCurrentCompletedDay: firstSixDays[0].dayNumber == inARow && firstSixDays[0].isTaken,
                          ),
                        SizedBox(height: edge * 0.4),
                        if (firstSixDays.length > 3)
                          DayCard(
                            day: firstSixDays[3],
                            currentDay: currentDay,
                            isCurrentCompletedDay: firstSixDays[3].dayNumber == inARow && firstSixDays[3].isTaken,
                          ),
                      ],
                    ),
                  ),
                  SizedBox(width: edge * 0.4),

                  // Column 2: Days 2 & 5
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (firstSixDays.length > 1)
                          DayCard(
                            day: firstSixDays[1],
                            currentDay: currentDay,
                            isCurrentCompletedDay: firstSixDays[1].dayNumber == inARow && firstSixDays[1].isTaken,
                          ),
                        SizedBox(height: edge * 0.4),
                        if (firstSixDays.length > 4)
                          DayCard(
                            day: firstSixDays[4],
                            currentDay: currentDay,
                            isCurrentCompletedDay: firstSixDays[4].dayNumber == inARow && firstSixDays[4].isTaken,
                          ),
                      ],
                    ),
                  ),
                  SizedBox(width: edge * 0.4),

                  // Column 3: Days 3 & 6
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (firstSixDays.length > 2)
                          DayCard(
                            day: firstSixDays[2],
                            currentDay: currentDay,
                            isCurrentCompletedDay: firstSixDays[2].dayNumber == inARow && firstSixDays[2].isTaken,
                          ),
                        SizedBox(height: edge * 0.4),
                        if (firstSixDays.length > 5)
                          DayCard(
                            day: firstSixDays[5],
                            currentDay: currentDay,
                            isCurrentCompletedDay: firstSixDays[5].dayNumber == inARow && firstSixDays[5].isTaken,
                          ),
                      ],
                    ),
                  ),
                  SizedBox(width: edge * 0.4),

                  // Column 4: Day 7
                  Expanded(
                    child: day7 != null
                        ? RewardCard(
                      day: day7,
                      currentDay: currentDay,
                      isCurrentCompletedDay: day7.dayNumber == inARow && day7.isTaken,
                    )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: edge * 2.5),

          // ── Bottom text ────────────────────────────────────────
          Padding(
            padding: EdgeInsets.symmetric(horizontal: edge),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TitleText(
                      text: "the_day".tr(),
                      fontSize: 20,
                      color: whiteColor,
                    ),
                    Container(
                      padding: EdgeInsets.all(edge * 0.5),
                      margin: EdgeInsets.symmetric(horizontal: edge * 0.2),
                      decoration: BoxDecoration(
                        color: whiteColor,
                        shape: BoxShape.circle,
                      ),
                      child: TitleText(
                        text: inARow.toString(),
                        color: mainOrangeColor,
                        fontSize: 30,
                      ),
                    ),
                    TitleText(
                      text: "in_a_row".tr(),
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
                SubTitleText(text: "streaks_hint".tr(), color: whiteColor),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(
          horizontal: edge * 1.3,
          vertical: edge * 2.5,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GoButton(
              fun: () => context.pop(),
              titleKey: "fantastic".tr(),
              btColor: whiteColor,
              textColor: mainBlueColor,
            ),
          ],
        ),
      ),
    );
  }
}

class DayCard extends StatefulWidget {
  final StreakDayModel day;
  final int currentDay;
  final bool isCurrentCompletedDay;

  const DayCard({
    super.key,
    required this.day,
    required this.currentDay,
    required this.isCurrentCompletedDay,
  });

  @override
  State<DayCard> createState() => _DayCardState();
}

class _DayCardState extends State<DayCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _opacityAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _scaleAnimation = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    if (widget.isCurrentCompletedDay) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isCompleted = widget.day.isTaken;
    final bool isSpecialReward = widget.day.type == 'hint';
    final starColor = isSpecialReward ? mainOrangeColor : blue800;

    Widget card = Container(
      padding: EdgeInsets.all(edge * 0.4),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(radiusInner),
        border: isCompleted ? Border.all(color: mainGreenColor, width: 2) : null,
      ),
      child: Column(
        children: [
          SubTitleText(text: "${"day".tr()} ${widget.day.dayNumber}"),
          SizedBox(height: edge * 0.5),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: edge * 0.5,
              vertical: edge * 0.2,
            ),
            decoration: BoxDecoration(
              color: blue100,
              borderRadius: BorderRadius.circular(radius * 2),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  isSpecialReward ? Assets.svgsStreaksHint : Assets.svgsCircleStar,
                  colorFilter: ColorFilter.mode(starColor, BlendMode.srcIn),
                ),
                SizedBox(width: edge * 0.2),
                SubTitleText(
                  text: widget.day.value.toString(),
                  fontSize: 12,
                  color: starColor,
                ),
              ],
            ),
          ),
          SizedBox(height: edge * 0.2),
          Align(
            alignment: Alignment.centerRight,
            child: isCompleted
                ? SvgPicture.asset(Assets.svgsSuccessIcon, width: 20)
                : Container(
              padding: EdgeInsets.all(edge * 0.2),
              decoration: const BoxDecoration(
                color: blue100,
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset(
                Assets.svgsLock,
                width: 12,
                height: 12,
                colorFilter: const ColorFilter.mode(
                  blue500,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ],
      ),
    );

    if (widget.isCurrentCompletedDay) {
      return AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Opacity(
            opacity: _opacityAnimation.value,
            child: Transform.scale(
              scale: _scaleAnimation.value,
              child: child,
            ),
          );
        },
        child: card,
      );
    }

    return card;
  }
}

class RewardCard extends StatefulWidget {
  final StreakDayModel day;
  final int currentDay;
  final bool isCurrentCompletedDay;

  const RewardCard({
    super.key,
    required this.day,
    required this.currentDay,
    required this.isCurrentCompletedDay,
  });

  @override
  State<RewardCard> createState() => _RewardCardState();
}

class _RewardCardState extends State<RewardCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _opacityAnimation = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _scaleAnimation = Tween<double>(begin: 0.98, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    if (widget.isCurrentCompletedDay) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isUnlocked = widget.day.isTaken;

    Widget card = Container(
      padding: EdgeInsets.all(edge * 0.4),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(radiusInner),
        border: isUnlocked ? Border.all(color: mainGreenColor, width: 2) : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              SubTitleText(text: "يوم ${widget.day.dayNumber}"),
              SizedBox(height: edge * 1.5),
              SvgPicture.asset(Assets.svgsBannerIcon, width: 56, height: 56),
              SizedBox(height: edge * 0.4),
              TitleText(
                text: widget.day.title,
                fontSize: 12,
                maxLine: 2,
                color: blue800,
              ),
            ],
          ),
          Align(
            alignment: Alignment.centerRight,
            child: isUnlocked
                ? SvgPicture.asset(Assets.svgsSuccessIcon, width: 20)
                : Container(
              padding: EdgeInsets.all(edge * 0.2),
              decoration: const BoxDecoration(
                color: blue100,
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset(
                Assets.svgsLock,
                width: 15,
                height: 15,
                colorFilter: const ColorFilter.mode(
                  blue800,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ],
      ),
    );

    if (widget.isCurrentCompletedDay) {
      return AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Opacity(
            opacity: _opacityAnimation.value,
            child: Transform.scale(
              scale: _scaleAnimation.value,
              child: child,
            ),
          );
        },
        child: card,
      );
    }

    return card;
  }
}