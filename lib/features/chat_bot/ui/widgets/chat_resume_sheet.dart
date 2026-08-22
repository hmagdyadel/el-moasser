import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:flutter/material.dart';

import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

/// Bottom sheet shown when entering the chat screen, asking whether to resume
/// the last conversation or start a new one.
///
/// Resolves via [Navigator.pop] to a non-null [bool]:
///   * `true`  → user chose "استكمال" (resume the previous session)
///   * `false` → user chose "محادثة جديدة" (start a new session)
///
/// The sheet is intentionally NOT dismissible: the user must pick one option so
/// a session is always created.
class ChatResumeSheet extends StatelessWidget {
  const ChatResumeSheet({super.key});

  /// Presents the sheet and returns the user's choice. Because the sheet cannot
  /// be dismissed without choosing, the result is effectively always non-null,
  /// but callers should still treat `null` (defensively) as "new".
  static Future<bool?> show(BuildContext context) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (_) => PopScope(
        // Block the system back button from dismissing without a choice.
        canPop: false,
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: const ChatResumeSheet(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: edge, vertical: edge * 1.2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TitleText(
              text: "resume_conversation_title".tr(),
              color: blackColor,
              fontSize: 18,
            ),
            SizedBox(height: edge / 2),
            SubTitleText(
              text: "resume_conversation_message".tr(),
              color: blue800,
              fontSize: 14,
            ),
            SizedBox(height: edge * 1.5),
            Row(
              children: [
                // New conversation (light / secondary)
                Expanded(
                  child: _ResumeButton(
                    label: "new_conversation".tr(),
                    filled: false,
                    onTap: () => Navigator.of(context).pop(false),
                  ),
                ),
                SizedBox(width: edge / 2),
                // Resume (dark / primary)
                Expanded(
                  child: _ResumeButton(
                    label: "resume_conversation".tr(),
                    filled: true,
                    onTap: () => Navigator.of(context).pop(true),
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

class _ResumeButton extends StatelessWidget {
  final String label;
  final bool filled;
  final VoidCallback onTap;

  const _ResumeButton({
    required this.label,
    required this.filled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return PressScale(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        height: 56,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: filled ? blackColor : blue50,
          borderRadius: BorderRadius.circular(radiusInput),
        ),
        child: TitleText(
          text: label,
          color: filled ? whiteColor : blue800,
          fontSize: 15,
        ),
      ),
    );
  }
}
