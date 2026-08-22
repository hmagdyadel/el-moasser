// 🎨 Custom painter
import 'package:flutter/material.dart';

import '../managers/color_manager.dart';

class AudioProgressPainter extends CustomPainter {
  final double currentProgress;
  final double bufferedProgress;
  final bool isPlaying;
  final bool hasStarted;
  final List<double> waveformHeights;

  AudioProgressPainter({
    required this.currentProgress,
    required this.bufferedProgress,
    required this.isPlaying,
    required this.hasStarted,
    required this.waveformHeights,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    final height = size.height;
    final width = size.width;

    for (int i = 0; i < waveformHeights.length; i++) {
      final x = (i / waveformHeights.length) * width;
      final barHeight = waveformHeights[i];
      final barProgress = (i / waveformHeights.length);
      final barWidth = 4.0;

      // Color the bar based on progress and if audio has started
      if (hasStarted && barProgress <= currentProgress) {
        paint.color = mainBlueColor; // Played portion (only if started)
      } else {
        paint.color = blue200; // Initial state or unPlayed portion
      }

      // Draw rounded rectangle instead of line
      final rect = Rect.fromCenter(
        center: Offset(x, height * 0.5),
        width: barWidth,
        height: barHeight,
      );

      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(2)),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(AudioProgressPainter oldDelegate) {
    return currentProgress != oldDelegate.currentProgress ||
        bufferedProgress != oldDelegate.bufferedProgress ||
        isPlaying != oldDelegate.isPlaying ||
        hasStarted != oldDelegate.hasStarted;
  }
}