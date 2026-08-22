import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/features/notifications/logic/notification_cubit.dart';
import 'package:el_moasser_app/features/weekly_competition/logic/competition_cubit.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/services/notification_service.dart';
import '../../data/models/missions_enum.dart';
import '../../data/models/weekly_competition_response.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

// ── layout constants ─────────────────────────────────────────────
const double _circleSize = 70.0;
const double _badgeHeight = 24.0;
const double _overlapShift = 10.0;
const double _connectorW = 29.0;
const double _lineThick = 4.0;

const double _totalHeight = _circleSize + _badgeHeight - _overlapShift;
const double _badgeCenterY = (_circleSize - _overlapShift) + (_badgeHeight / 2);

// ────────────────────────────────────────────────────────────────

class MissionProgressWidget extends StatelessWidget {
  const MissionProgressWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CompetitionCubit>();

    return SizedBox(
      height: _totalHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: cubit.competitionResponse?.competitionSections?.length ?? 0,
        itemBuilder: (context, index) {
          final mission = cubit.competitionResponse!.competitionSections![index];

          final isFirst = index == 0;
          final isLast = index == cubit.competitionResponse!.competitionSections!.length - 1;

          final leftLineColor = isFirst
              ? null
              : cubit.competitionResponse!.competitionSections![index - 1].status == MissionState.redeemed
              ? mainGreenColor
              : blue300;

          final rightLineColor = isLast
              ? null
              : (mission.status == MissionState.redeemed)
              ? mainGreenColor
              : blue300;

          return Skeleton.leaf(
            child: _MissionNode(competitionSection: mission, isFirst: isFirst, isLast: isLast, leftLineColor: leftLineColor, rightLineColor: rightLineColor),
          );
        },
      ),
    );
  }
}

// ─── Node ─────────────────────────────────────────────────────────────────────
// Each node includes the circle, badge, AND its connector line segments.
// Z-order in Stack (bottom → top): lines → circle → badge.

class _MissionNode extends StatefulWidget {
  final CompetitionSectionModel competitionSection;
  final bool isFirst;
  final bool isLast;
  final Color? leftLineColor;
  final Color? rightLineColor;

  const _MissionNode({required this.competitionSection, required this.isFirst, required this.isLast, this.leftLineColor, this.rightLineColor});

  @override
  State<_MissionNode> createState() => _MissionNodeState();
}

class _MissionNodeState extends State<_MissionNode> {
  bool _isClaiming = false;

  Color get _borderColor => widget.competitionSection.status == MissionState.coming
      ? blue300
      : widget.competitionSection.status == MissionState.current
      ? mainOrangeColor
      : mainGreenColor;

  // ── Notification helpers ────────────────────────────────────────

  void _showPointsNotification(BuildContext context) {
    NotificationService.instance.show(
      context: context,
      title: TitleText(text: "congratulation".tr(), fontSize: 14, color: mainBlueColor, align: TextAlign.start),
      message: SubTitleText(
        text: "got_points".tr(args: [widget.competitionSection.numberOfPoints.toString()]),
        fontSize: 14,
        color: mainBlueColor,
        align: TextAlign.start,
      ),
      icon: Container(margin: .fromSTEB(edge, 0, 0, 0), child: SvgPicture.asset(Assets.svgsStars)),
    );
  }

  void _showHintsNotification(BuildContext context) {
    NotificationService.instance.show(
      context: context,
      title: TitleText(text: "congratulation".tr(), fontSize: 14, color: mainBlueColor, align: TextAlign.start),
      message: SubTitleText(
        text: "got_ideas".tr(args: [widget.competitionSection.numberOfHints.toString()]),
        fontSize: 14,
        color: mainBlueColor,
        align: TextAlign.start,
      ),
      icon: Container(margin: .fromSTEB(edge, 0, 0, 0), child: SvgPicture.asset(Assets.svgsStars)),
    );
  }

  void _showCourseNotification(BuildContext context) {
    NotificationService.instance.show(
      context: context,
      title: TitleText(text: "congratulation".tr(), fontSize: 14, color: mainBlueColor, align: TextAlign.start),
      message: SubTitleText(text: "got_course".tr(), fontSize: 14, color: mainBlueColor, align: TextAlign.start),
      icon: Container(margin: .fromSTEB(edge, 0, 0, 0), child: SvgPicture.asset(Assets.svgsStars)),
    );
  }

  // ── Main tap handler ────────────────────────────────────────────

  Future<void> _onShimmerTap() async {
    if (_isClaiming) return;
    final section = widget.competitionSection;

    setState(() => _isClaiming = true);

    // 1. Show up to 3 notifications sequentially (before API call)
    if ((section.numberOfPoints ?? 0) > 0) {
      _showPointsNotification(context);
    }

    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;

    if ((section.numberOfHints ?? 0) > 0) {
      _showHintsNotification(context);
    }

    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;

    if (section.hasSubjectGift ?? false) {
      _showCourseNotification(context);
    }

    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;

    // 2. Call claim API — cubit emits the right state when done
    try {
      await context.read<CompetitionCubit>().claimSectionAndFetchSubjects(
        section.id!,
        hasSubjectGift: section.hasSubjectGift ?? false,
      );
      if (!mounted) return;
      context.read<NotificationCubit>().getGeneralInformation();
    } finally {
      if (mounted) setState(() => _isClaiming = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isRtL = context.locale.languageCode == 'ar';

    // Each non-last node = circle (75px) + full connector gap (24px).
    // Last node = circle only (75px).
    final double nodeWidth = _circleSize + (widget.isLast ? 0 : _connectorW);

    return SizedBox(
      width: nodeWidth,
      height: _totalHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // ① Left line
          if (widget.leftLineColor != null)
            Positioned(
              left: !isRtL ? -1 : null,
              right: isRtL ? -1 : null,
              top: _badgeCenterY - _lineThick / 2,
              width: _circleSize / 2 + 1,
              height: _lineThick,
              child: Container(decoration: BoxDecoration(color: widget.leftLineColor)),
            ),

          // ② Right line
          if (widget.rightLineColor != null)
            Positioned(
              left: !isRtL ? _circleSize / 2 : null,
              right: isRtL ? _circleSize / 2 : null,
              top: _badgeCenterY - _lineThick / 2,
              width: nodeWidth - _circleSize / 2 + 1,
              height: _lineThick,
              child: Container(decoration: BoxDecoration(color: widget.rightLineColor)),
            ),

          // ③ Circle — dimmed while the claim request is in flight
          Positioned(
            top: 0,
            left: !isRtL ? 0 : null,
            right: isRtL ? 0 : null,
            child: AnimatedOpacity(
              opacity: _isClaiming ? .5 : 1,
              duration: const Duration(milliseconds: 200),
              child: _buildCircle(),
            ),
          ),

          // ④ Shimmer (only when status == completed)
          if (widget.competitionSection.status == MissionState.completed)
            Positioned(
              top: 0,
              left: !isRtL ? -10 : null,
              right: isRtL ? -10 : null,
              child: PressScale(
                onTap: _isClaiming ? null : _onShimmerTap,
                child: SizedBox(
                  width: _circleSize + 20,
                  height: _circleSize + 20,
                  child: LottieBuilder.asset(Assets.lottieFilesLibreShimmer, width: _circleSize + 20, height: _circleSize + 20),
                ),
              ),
            ),

          // ⑤ Badge
          Positioned(
            top: _circleSize - _overlapShift,
            left: !isRtL ? 0 : null,
            right: isRtL ? 0 : null,
            width: _circleSize,
            child: Center(
              child: AnimatedOpacity(
                opacity: _isClaiming ? .5 : 1,
                duration: const Duration(milliseconds: 200),
                child: _buildCoinBadge(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCircle() {
    return Container(
      width: _circleSize,
      height: _circleSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: _borderColor, width: 2),
        color: Colors.white,
      ),
      child: _ChestIcon(state: widget.competitionSection.status ?? MissionState.coming),
    );
  }

  Widget _buildCoinBadge() {
    final bool isCompleted = widget.competitionSection.status == MissionState.completed;
    final bool isComing = widget.competitionSection.status == MissionState.coming;
    final bool isCurrent = widget.competitionSection.status == MissionState.current;

    return Container(
      height: _badgeHeight,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: isComing
            ? blue300
            : isCurrent
            ? mainOrangeColor
            : mainGreenColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          TitleText(text: '${widget.competitionSection.numberOfPoints}', color: whiteColor, fontSize: 13),
          const SizedBox(width: 4),
          if (isCompleted)
            Container(
              width: 16,
              height: 16,
              padding: const EdgeInsets.all(2),
              alignment: Alignment.center,
              decoration: BoxDecoration(color: whiteColor, borderRadius: BorderRadius.circular(keyboardRadius)),
              child: SvgPicture.asset(Assets.svgsCheck, colorFilter: ColorFilter.mode(mainGreenColor, BlendMode.srcIn)),
            )
          else if (isCurrent)
            Container(
              width: 16,
              height: 16,
              //padding: const EdgeInsets.all(2),
              alignment: Alignment.center,
              decoration: BoxDecoration(color: whiteColor, borderRadius: BorderRadius.circular(keyboardRadius)),
              child: SvgPicture.asset(Assets.svgsWait, colorFilter: ColorFilter.mode(mainOrangeColor, BlendMode.srcIn)),
            )
          else
            SizedBox(width: 14, height: 14, child: SvgPicture.asset(Assets.svgsStars)),
        ],
      ),
    );
  }
}

// ─── Chest icon ───────────────────────────────────────────────────────────────

class _ChestIcon extends StatelessWidget {
  final MissionState state;
  const _ChestIcon({required this.state});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: state != MissionState.completed ? SvgPicture.asset(state != MissionState.redeemed ? Assets.svgsClosePointBox : Assets.svgsPointBox, width: 45) : PulsingIcon(asset: state == MissionState.redeemed ? Assets.svgsPointBox : Assets.svgsClosePointBox),
    );
  }
}

class PulsingIcon extends StatefulWidget {
  final String asset;
  final double size;

  const PulsingIcon({super.key, required this.asset, this.size = 45});

  @override
  State<PulsingIcon> createState() => _PulsingIconState();
}

class _PulsingIconState extends State<PulsingIcon> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.95, end: 1.05).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      child: SvgPicture.asset(widget.asset, width: widget.size),
    );
  }
}
