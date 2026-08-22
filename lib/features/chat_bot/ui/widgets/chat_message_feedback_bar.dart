import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/constants/string_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../generated/assets.dart';
import '../../data/models/chat_message.dart';

/// Like / dislike pills shown under a finished assistant reply.
///
/// Replaces the old long-press popup: the two actions sit inline at the end of
/// the message so they are discoverable without a hidden gesture. Once the user
/// picks one, both pills are swapped for a short "thanks" confirmation.
class ChatMessageFeedbackBar extends StatelessWidget {
  const ChatMessageFeedbackBar({
    required this.rating,
    required this.onRate,
    super.key,
  });

  /// Rating already on the message; non-null renders the confirmation instead
  /// of the pills.
  final MessageRating? rating;

  /// Called with the picked rating. Tapping a pill is one-way — the bar is
  /// replaced by the confirmation, so there is no un-rate path here.
  final ValueChanged<MessageRating> onRate;

  @override
  Widget build(BuildContext context) {
    // Cross-fade between the two pills and the confirmation so the swap reads
    // as a response to the tap rather than a layout jump.
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      child: rating == null
          ? Row(
              key: const ValueKey('pills'),
              mainAxisSize: MainAxisSize.min,
              children: [
                _FeedbackPill(
                  icon: Assets.svgsLike,
                  tooltip: 'good'.tr(),
                  onTap: () => onRate(MessageRating.up),
                ),
                SizedBox(width: edge * 0.4),
                _FeedbackPill(
                  icon: Assets.svgsDislike,
                  tooltip: 'not_good'.tr(),
                  onTap: () => onRate(MessageRating.down),
                ),
              ],
            )
          : _FeedbackSentNote(key: const ValueKey('sent')),
    );
  }
}

/// One light-grey circular button wrapping a single icon.
class _FeedbackPill extends StatelessWidget {
  const _FeedbackPill({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final String icon;

  /// The action has no visible label, so it carries its meaning here — this is
  /// also what a screen reader announces.
  final String tooltip;

  final VoidCallback onTap;

  /// Diameter of the circle. Kept a touch under the 48px Material minimum to
  /// stay visually light; the tooltip and spacing keep the two distinguishable.
  static const double _size = 32;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        child: Material(
          color: blue50,
          shape: CircleBorder(side: BorderSide(color: blue100)),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            customBorder: const CircleBorder(),
            child: SizedBox(
              width: _size,
              height: _size,
              child: Center(
                // The source SVGs are a hardcoded near-black; tint them down so
                // the glyph sits quietly inside the grey circle.
                child: SvgPicture.asset(
                  icon,
                  width: 15,
                  height: 15,
                  colorFilter:
                      const ColorFilter.mode(blue600, BlendMode.srcIn),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Confirmation shown in place of the pills once a rating is submitted.
///
/// Deliberately unstyled — no pill, no border — so it reads as a passing note
/// rather than another tappable action.
class _FeedbackSentNote extends StatelessWidget {
  const _FeedbackSentNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: edge * 0.3,
        vertical: edge * 0.35,
      ),
      child: Text(
        'feedback_sent'.tr(),
        style: TextStyle(
          fontSize: 11.sp,
          color: blue500.withValues(alpha: 0.7),
          fontFamily: fontName,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
