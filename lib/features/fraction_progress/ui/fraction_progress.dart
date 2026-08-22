import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:el_moasser_app/core/theming/widgets/animated_progress.dart';

class FractionProgress extends StatelessWidget {
  final int current;
  final int total;
  final double strokeWidth;

  const FractionProgress({
    super.key,
    required this.current,
    required this.total,
    this.strokeWidth = 8,
  });

  @override
  Widget build(BuildContext context) {
    final progress = total == 0 ? 0.0 : current / total;

    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox.expand( // 👈 THIS is the missing piece
          child: AnimatedCircularProgress(
            value: progress,
            strokeWidth: strokeWidth,
            backgroundColor: Colors.grey.shade300,
            color: const Color(0xFF2F6DB5),
          ),
        ),
        // Only the numerator counts up; the total is a fixed reference the
        // user reads against, so animating it would just look unstable.
        AnimatedCounter(
          value: current,
          builder: (context, value) => RichText(
          text: TextSpan(
            text: value.toString(),
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: blue900,
            ),
            children: [
              TextSpan(
                text: '/${total.toString()}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: blue900,
                ),
              ),
            ],
          ),
          ),
        )
      ],
    );
  }
}

