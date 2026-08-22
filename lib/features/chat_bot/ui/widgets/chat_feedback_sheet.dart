import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/x_button.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

/// What the user did with the feedback sheet.
enum ChatFeedbackResult {
  /// Picked "Good".
  good,

  /// Picked "Not good".
  notGood,

  /// Tapped "Exit" — no rating, but still leaving the chat.
  exit,

  /// Tapped the X button — dismiss the sheet and stay in the chat.
  cancel,
}

/// Bottom sheet shown when the user leaves the chat screen, asking them to rate
/// their last conversation with the assistant.
///
/// Rating is always optional. The X button cancels the exit entirely — it
/// closes the sheet and keeps the user in the chat. Every other way out
/// (Good, Not good, "Exit", a swipe-down or a system back) leaves the chat.
///
/// Resolves to a [ChatFeedbackResult] via [Navigator.pop]. A `null` result
/// (swipe-down / system back, which the sheet cannot intercept) is treated as
/// [ChatFeedbackResult.exit].
///
/// Use [ChatFeedbackSheet.show] and inspect the result:
/// ```dart
/// final result = await ChatFeedbackSheet.show(context);
/// if (result == ChatFeedbackResult.cancel) return; // stay in the chat
/// ```
class ChatFeedbackSheet extends StatelessWidget {
  const ChatFeedbackSheet({super.key});

  /// Presents the sheet and returns the user's choice (see class docs).
  ///
  /// Never resolves to `null`: a swipe-down or system back is reported as
  /// [ChatFeedbackResult.exit] so callers only handle the four real cases.
  static Future<ChatFeedbackResult> show(BuildContext context) async {
    final result = await showModalBottomSheet<ChatFeedbackResult>(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: const ChatFeedbackSheet(),
      ),
    );
    // Dismissed by swipe / system back → leave without rating.
    return result ?? ChatFeedbackResult.exit;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: edge, vertical: edge),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Close button aligned to the end, as in the design. Closes the
            // sheet only — the user stays in the chat.
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: XButton(
                onTap: () => context.pop(ChatFeedbackResult.cancel),
              ),
            ),
            SizedBox(height: edge / 2),
            TitleText(
              text: "help_improve_zaki".tr(),
              color: aiColor,
              fontSize: 18,
              align: TextAlign.center,
            ),
            SizedBox(height: edge / 2),
            SubTitleText(
              text: "rate_last_conversation".tr(),
              color: blue800,
              fontSize: 14,
              align: TextAlign.center,
            ),
            SizedBox(height: edge * 1.5),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _FeedbackOption(
                  icon: Assets.svgsVeryBad,
                  label: "not_good".tr(),
                  onTap: () => context.pop(ChatFeedbackResult.notGood),
                ),
                SizedBox(width: edge * 2),
                _FeedbackOption(
                  icon: Assets.svgsGood,
                  label: "good".tr(),
                  onTap: () => context.pop(ChatFeedbackResult.good),
                ),
              ],
            ),
            SizedBox(height: edge * 1.5),
            // Explicit way out: leaving the chat never requires a rating.
            GoButton(
              titleKey: "exit".tr(),
              btColor: secBlueColor,
              textColor: mainBlueColor,
              fun: () => context.pop(ChatFeedbackResult.exit),
            ),
            SizedBox(height: edge),
          ],
        ),
      ),
    );
  }
}

/// A single circular icon option (thumbs up / thumbs down) with a label below.
class _FeedbackOption extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback onTap;

  const _FeedbackOption({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return PressScale(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: blue50,
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(icon, width: 28, height: 28),
          ),
          SizedBox(height: edge / 2),
          SubTitleText(
            text: label,
            color: blue600,
            fontSize: 14,
          ),
        ],
      ),
    );
  }
}
