import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../constants/app_enums.dart';
import '../../constants/dimensions_constants.dart';
import '../../../generated/assets.dart';
import '../managers/color_manager.dart';

/// The corner badge on a subject card saying how the student can reach it.
///
/// Shared so the two cards cannot disagree: the home card used to pick between
/// only two icons, so a paid subject — one the student has NOT subscribed to —
/// was given the gift icon that means "free".
///
/// The icons follow [AccessLevelEnum], whose meaning is set by the subject
/// details screen: 1 is subscribed, 2 is free, and anything else is paid, which
/// that screen labels "not_subscribe" and offers to unlock by barcode.
class AccessLevelBadge extends StatelessWidget {
  const AccessLevelBadge({super.key, required this.accessLevel, this.padding});

  /// Null is treated as paid, matching the subject screens, which fall back to
  /// [AccessLevelEnum.paid] whenever the API leaves the field out.
  final int? accessLevel;

  final double? padding;

  String get _icon {
    if (accessLevel == AccessLevelEnum.subscribed.value) {
      // An open padlock: the student already has this one.
      return Assets.svgsSubjectLock;
    }
    if (accessLevel == AccessLevelEnum.free.value) return Assets.svgsSubjectGift;
    // Closed padlock — paid, and not subscribed to.
    return Assets.svgsLock;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(padding ?? edge * 0.35),
      decoration: BoxDecoration(
        color: blue900.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(keyboardRadius),
      ),
      child: SvgPicture.asset(_icon, fit: BoxFit.contain, width: 18),
    );
  }
}
