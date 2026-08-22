import 'dart:math';

import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fly_to_target/fly_to_target.dart';

import '../constants/dimensions_constants.dart';
import '../theming/widgets/learn_object_and_points_handle/animated_star_cluster.dart';
import 'audio_service.dart';


class CoinAnimationService {
  final FlyToTargetController flyController;
  final AudioService _audioService = AudioService();

  bool _isAnimating = false;

  CoinAnimationService({required this.flyController});

  /// points have been persisted.
  Future<void> triggerAnimation(
    BuildContext context,
    int earnedPoints,
    GlobalKey targetKey,
  ) async {
    if (_isAnimating || earnedPoints <= 0 || !context.mounted) return;

    _isAnimating = true;
    // 🎵 Play coin sound at the start
    _playCoinsSound();

    // 📳 Initial vibration when animation starts
    HapticFeedback.mediumImpact();

    final Offset gatherPoint = Offset(
      width / 2,
      height - 120,
    );

    final int visualStars = min(earnedPoints, 18);

    final FlyItem starGroup = FlyItem.fromOffset(
      offset: gatherPoint,
      size: const Size(300, 300),
      child: AnimatedStarCluster(
        count: visualStars,
        spreadRadius: 140,
        spreadDuration: const Duration(milliseconds: 700),
      ),
    );


    // Let the stars spread and hold for a moment before flying
    await Future.delayed(const Duration(milliseconds: 600));
    if (!context.mounted) {
      _isAnimating = false;
      return;
    }

    // Schedule haptic when coins are mid-flight
    Future.delayed(const Duration(milliseconds: 900), () {
      HapticFeedback.heavyImpact();
    });

    // Schedule another haptic near the end
    Future.delayed(const Duration(milliseconds: 1500), () {
      HapticFeedback.mediumImpact();
    });

    /// COLLECT → fly to target with longer, more dramatic animation
    await flyController.fly(
      item: starGroup,
      target: FlyTargetFromKey(targetKey),
      config: FlyAnimationConfig(
        duration: const Duration(milliseconds: 1800),
        curve: Curves.easeInOutQuart,
        staggerDelay: const Duration(milliseconds: 60),
        effects: FlyEffects(
          scale: ScaleEffect(endScale: 0.2),
          fade: FadeEffect(startAt: 0.9),
        ),
        decorations: [
          SparkleDecorationConfig(count: 14),
        ],
      ),
    );
    if (context.mounted) {

      HapticFeedback.lightImpact();

      _isAnimating = false;
    }
  }

  /// Play coin collection sound
  void _playCoinsSound() {
    try {
      _audioService.playAudio(
        src: Assets.soundsCoins,
        volume: 0.7,
        isAsset: true,
      );
    } catch (e) {
      debugPrint('Failed to play coin sound: $e');
    }
  }

  void dispose() {
    // Add any cleanup if needed
  }
}
