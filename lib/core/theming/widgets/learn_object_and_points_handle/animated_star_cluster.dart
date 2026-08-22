import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../generated/assets.dart';

class AnimatedStarCluster extends StatefulWidget {
  final int count;
  final Duration spreadDuration;
  final double spreadRadius;

  const AnimatedStarCluster({
    super.key,
    required this.count,
    this.spreadDuration = const Duration(milliseconds: 400),
    this.spreadRadius = 100,
  });

  @override
  State<AnimatedStarCluster> createState() => _AnimatedStarClusterState();
}

class _AnimatedStarClusterState extends State<AnimatedStarCluster>
    with TickerProviderStateMixin {
  late final AnimationController _spreadController;
  late final AnimationController _pulseController;
  late final List<Offset> _targets;
  late final List<double> _starScales;

  @override
  void initState() {
    super.initState();

    _spreadController = AnimationController(
      vsync: this,
      duration: widget.spreadDuration,
    );

    // Pulsing glow effect that loops
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);

    final random = Random();
    _targets = _generateRandomTargets();
    // Varied star sizes for a more natural look (0.8x to 1.3x)
    _starScales = List.generate(
      widget.count,
      (_) => 0.8 + random.nextDouble() * 0.5,
    );
    _spreadController.forward();
  }

  List<Offset> _generateRandomTargets() {
    final random = Random();
    return List.generate(widget.count, (_) {
      final dx =
          random.nextDouble() * widget.spreadRadius * 2 - widget.spreadRadius;
      final dy =
          random.nextDouble() * widget.spreadRadius * 2 - widget.spreadRadius;
      return Offset(dx, dy);
    });
  }

  @override
  void dispose() {
    _spreadController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.spreadRadius * 2,
      height: widget.spreadRadius * 2,
      child: AnimatedBuilder(
        animation: Listenable.merge([_spreadController, _pulseController]),
        builder: (_, _) {
          return Stack(
            alignment: Alignment.center,
            children: List.generate(widget.count, (index) {
              final offset = Offset.lerp(
                Offset.zero,
                _targets[index],
                Curves.easeOutCubic.transform(_spreadController.value),
              )!;

              // Each star pulses slightly with a phase offset
              final pulsePhase = (index / widget.count);
              final pulseValue = (sin((_pulseController.value + pulsePhase) * pi * 2) * 0.15) + 1.0;
              final baseSize = 28.0 * _starScales[index];
              final size = baseSize * pulseValue;

              return Transform.translate(
                offset: offset,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFFD700).withValues(alpha: 0.4 * pulseValue),
                        blurRadius: 12 * pulseValue,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: SvgPicture.asset(
                    Assets.svgsStars,
                    width: size,
                    height: size,
                  ),
                ),
              );
            }),
          );
        },
      ),
    );
  }
}
