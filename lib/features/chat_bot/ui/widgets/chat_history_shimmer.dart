import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';

/// Shimmer placeholder shown while a resumed conversation's history is loading.
///
/// Mimics the chat layout — alternating user bubbles (start-aligned) and AI
/// bubbles (end-aligned, with an avatar dot) at varying widths — so the wait
/// reads as "messages are coming" rather than a generic spinner.
class ChatHistoryShimmer extends StatelessWidget {
  const ChatHistoryShimmer({super.key});

  // Fake bubble layout: (isUser, widthFactor, lineCount).
  static const List<_ShimmerBubble> _bubbles = [
    _ShimmerBubble(isUser: true, widthFactor: 0.55, lines: 1),
    _ShimmerBubble(isUser: false, widthFactor: 0.75, lines: 3),
    _ShimmerBubble(isUser: true, widthFactor: 0.4, lines: 1),
    _ShimmerBubble(isUser: false, widthFactor: 0.8, lines: 2),
    _ShimmerBubble(isUser: true, widthFactor: 0.6, lines: 2),
    _ShimmerBubble(isUser: false, widthFactor: 0.7, lines: 3),
  ];

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      effect: ShimmerEffect(
        baseColor: blue100,
        highlightColor: blue50,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: edge, vertical: edge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: _bubbles
              .map((b) => Padding(
                    padding: EdgeInsets.only(bottom: edge * 0.75),
                    child: b,
                  ))
              .toList(),
        ),
      ),
    );
  }
}

class _ShimmerBubble extends StatelessWidget {
  final bool isUser;
  final double widthFactor;
  final int lines;

  const _ShimmerBubble({
    required this.isUser,
    required this.widthFactor,
    required this.lines,
  });

  @override
  Widget build(BuildContext context) {
    final maxWidth = MediaQuery.of(context).size.width * widthFactor;

    final bubble = Skeleton.leaf(
      child: Container(
        constraints: BoxConstraints(maxWidth: maxWidth),
        padding: EdgeInsets.symmetric(
          horizontal: edge * 0.9,
          vertical: edge * 0.7,
        ),
        decoration: BoxDecoration(
          color: blue100,
          borderRadius: BorderRadius.circular(radiusInput),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: List.generate(lines, (i) {
            // Last line is shorter, like a real wrapped paragraph.
            final isLast = i == lines - 1;
            return Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 6),
              child: Container(
                height: 10,
                width: isLast ? maxWidth * 0.5 : maxWidth,
                decoration: BoxDecoration(
                  color: whiteColor,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            );
          }),
        ),
      ),
    );

    return Row(
      mainAxisAlignment:
          isUser ? MainAxisAlignment.start : MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Flexible(child: bubble),
        // AI bubbles carry a trailing avatar dot, matching the real layout.
        if (!isUser) ...[
          const SizedBox(width: 6),
          Skeleton.leaf(
            child: Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: blue100,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
