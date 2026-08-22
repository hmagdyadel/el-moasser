// lib/core/theming/widgets/animated_ai_icon.dart
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AnimatedAiIcon extends StatefulWidget {
  const AnimatedAiIcon({super.key, this.width = 150});
  final double width;

  @override
  State<AnimatedAiIcon> createState() => _AnimatedAiIconState();
}

class _AnimatedAiIconState extends State<AnimatedAiIcon>
    with TickerProviderStateMixin {
  late final _floatCtrl = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1600))
    ..repeat(reverse: true);
  late final _float = CurvedAnimation(parent: _floatCtrl, curve: Curves.easeInOut);

  late final _auraCtrl = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1400))
    ..repeat(reverse: true);
  late final _aura = CurvedAnimation(parent: _auraCtrl, curve: Curves.easeInOut);

  late final _orbitCtrl = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 7000))
    ..repeat();

  late final _blinkCtrl = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 4500))
    ..repeat();
  late final _blink = TweenSequence<double>([
    TweenSequenceItem(tween: ConstantTween(1.0), weight: 88),
    TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.08), weight: 5),
    TweenSequenceItem(tween: Tween(begin: 0.08, end: 1.0), weight: 7),
  ]).animate(_blinkCtrl);

  late final _sparkle1Ctrl = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1300))
    ..repeat(reverse: true);
  late final _sparkle2Ctrl = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1550));
  late final _sparkle3Ctrl = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1150));
  late final _starsCtrl = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 2000));

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 400),
            () => mounted ? _sparkle2Ctrl.repeat(reverse: true) : null);
    Future.delayed(const Duration(milliseconds: 900),
            () => mounted ? _sparkle3Ctrl.repeat(reverse: true) : null);
    Future.delayed(const Duration(milliseconds: 200),
            () => mounted ? _starsCtrl.repeat(reverse: true) : null);
  }

  @override
  void dispose() {
    for (final c in [
      _floatCtrl, _auraCtrl, _orbitCtrl, _blinkCtrl,
      _sparkle1Ctrl, _sparkle2Ctrl, _sparkle3Ctrl, _starsCtrl
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.width;
    final scale = s / 140;

    return SizedBox(
      width: s,
      height: s,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _aura,
            builder: (_, child) => Opacity(
              opacity: 0.22 - (_aura.value * 0.15),
              child: Transform.scale(scale: 1 + _aura.value * 0.14, child: child),
            ),
            child: _svg(_auraSvg, s),
          ),
          AnimatedBuilder(
            animation: _float,
            builder: (_, child) => Transform.translate(
              offset: Offset(0, -10 * scale * _float.value),
              child: child,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                _svg(_baseSvg, s),
                AnimatedBuilder(
                  animation: _blink,
                  builder: (_, child) => Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()..scaleByDouble(1.0, _blink.value, 1.0, 1.0),
                    child: child,
                  ),
                  child: _svg(_eyesSvg, s),
                ),
                AnimatedBuilder(
                  animation: _orbitCtrl,
                  builder: (_, child) => Transform.rotate(
                    angle: _orbitCtrl.value * 2 * math.pi,
                    child: child,
                  ),
                  child: _svg(_orbitSvg, s),
                ),
                AnimatedBuilder(
                  animation: _starsCtrl,
                  builder: (_, child) => Transform.translate(
                    offset: Offset(0, -5 * scale * _starsCtrl.value),
                    child: Transform.rotate(
                      angle: 8 * math.pi / 180 * _starsCtrl.value,
                      child: child,
                    ),
                  ),
                  child: _svg(_starSvg, s),
                ),
                _sparkle(_sparkle1Ctrl, _sparkle1Svg, s, 0.5, 1.0),
                _sparkle(_sparkle2Ctrl, _sparkle2Svg, s, 0.3, 0.9),
                _sparkle(_sparkle3Ctrl, _sparkle3Svg, s, 0.4, 0.8),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sparkle(AnimationController ctrl, String svg, double size,
      double minScale, double maxOpacity) {
    return AnimatedBuilder(
      animation: ctrl,
      builder: (_, child) => Opacity(
        opacity: ctrl.value * maxOpacity,
        child: Transform.scale(
            scale: minScale + (1 - minScale) * ctrl.value, child: child),
      ),
      child: _svg(svg, size),
    );
  }

  Widget _svg(String data, double size) =>
      SvgPicture.string(data, width: size, height: size);
}

const _auraSvg = '''<svg viewBox="0 0 140 140" xmlns="http://www.w3.org/2000/svg">
<circle cx="70" cy="70" r="66" stroke="#D94050" stroke-width="2" stroke-dasharray="7 5" fill="none"/></svg>''';

const _baseSvg = '''<svg viewBox="0 0 140 140" xmlns="http://www.w3.org/2000/svg">
<path d="M10 76 A60 60 0 1 1 130 76" fill="#D94050"/>
<path d="M24 77 A46 46 0 1 1 116 77" fill="#F5EDE8"/>
<path d="M23 66 A47 47 0 0 1 117 66 L104 66 A34 34 0 0 0 36 66 Z" fill="#1C1C1E"/>
<circle cx="70" cy="76" r="27" fill="#1C1C1E"/>
<path d="M43 76 A27 27 0 0 0 97 76 Z" fill="#D94050"/>
<circle cx="61.5" cy="67" r="2.5" fill="#1C1C1E"/>
<circle cx="78.5" cy="67" r="2.5" fill="#1C1C1E"/>
<circle cx="62.5" cy="66" r="1" fill="white"/>
<circle cx="79.5" cy="66" r="1" fill="white"/>
<path d="M62 75 Q70 80 78 75" stroke="white" stroke-width="1.5" fill="none" stroke-linecap="round"/>
</svg>''';

const _eyesSvg = '''<svg viewBox="0 0 140 140" xmlns="http://www.w3.org/2000/svg">
<rect x="57" y="62" width="9" height="8" rx="4.5" fill="white"/>
<rect x="74" y="62" width="9" height="8" rx="4.5" fill="white"/></svg>''';

const _orbitSvg = '''<svg viewBox="0 0 140 140" xmlns="http://www.w3.org/2000/svg">
<circle cx="70" cy="6" r="4" fill="#D94050"/></svg>''';

const _starSvg = '''<svg viewBox="0 0 140 140" xmlns="http://www.w3.org/2000/svg">
<polygon points="105,22 107,28 113,28 108,32 110,38 105,34 100,38 102,32 97,28 103,28" fill="#D94050" opacity="0.9" transform="scale(0.55) translate(85,20)"/></svg>''';

const _sparkle1Svg = '''<svg viewBox="0 0 140 140" xmlns="http://www.w3.org/2000/svg"><circle cx="108" cy="40" r="3" fill="#D94050"/></svg>''';
const _sparkle2Svg = '''<svg viewBox="0 0 140 140" xmlns="http://www.w3.org/2000/svg"><circle cx="32" cy="35" r="2.5" fill="#D94050"/></svg>''';
const _sparkle3Svg = '''<svg viewBox="0 0 140 140" xmlns="http://www.w3.org/2000/svg"><circle cx="115" cy="68" r="2" fill="#1C1C1E"/></svg>''';