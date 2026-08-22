import 'package:flutter/material.dart';

/// Default timing for dashboard-style reveals, shared by everything in this
/// file so bars, rings and counters on the same screen stay in step.
const Duration kProgressAnimationDuration = Duration(milliseconds: 900);
const Curve kProgressAnimationCurve = Curves.easeOutCubic;

/// Drives a value from 0 up to [value] once the widget appears, and animates
/// again whenever [value] changes.
///
/// Wraps the builder pattern shared by the bar, ring and counter below: they
/// differ only in what they paint, not in how they animate.
class AnimatedValue extends StatefulWidget {
  const AnimatedValue({
    super.key,
    required this.value,
    required this.builder,
    this.duration = kProgressAnimationDuration,
    this.curve = kProgressAnimationCurve,
    this.delay = Duration.zero,
    this.animateOnInit = true,
  });

  final double value;
  final Widget Function(BuildContext context, double value) builder;
  final Duration duration;
  final Curve curve;

  /// Lets a column of cards cascade rather than all filling at once.
  final Duration delay;

  /// When false, the initial value is shown immediately without animating.
  /// The animation only plays when [value] changes afterwards.
  final bool animateOnInit;

  @override
  State<AnimatedValue> createState() => _AnimatedValueState();
}

class _AnimatedValueState extends State<AnimatedValue> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    if (widget.animateOnInit) {
      _animation = _tween(0, widget.value);
      _start();
    } else {
      // Show the initial value directly; only animate when it changes.
      _animation = _tween(widget.value, widget.value);
    }
  }

  Animation<double> _tween(double from, double to) => Tween<double>(
        begin: from,
        end: to,
      ).animate(CurvedAnimation(parent: _controller, curve: widget.curve));

  Future<void> _start() async {
    if (widget.delay > Duration.zero) {
      await Future<void>.delayed(widget.delay);
      if (!mounted) return;
    }
    _controller.forward();
  }

  @override
  void didUpdateWidget(AnimatedValue oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value == widget.value) return;
    // Continue from wherever the previous run reached, so a value that updates
    // mid-flight glides instead of snapping back to zero.
    _animation = _tween(_animation.value, widget.value);
    _controller
      ..reset()
      ..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, _) => widget.builder(context, _animation.value),
    );
  }
}

/// A [LinearProgressIndicator] that fills from empty on first paint.
class AnimatedLinearProgress extends StatelessWidget {
  const AnimatedLinearProgress({
    super.key,
    required this.value,
    required this.color,
    this.backgroundColor,
    this.minHeight = 12,
    this.borderRadius = 16,
    this.duration = kProgressAnimationDuration,
    this.curve = kProgressAnimationCurve,
    this.delay = Duration.zero,
  });

  /// 0..1
  final double value;
  final Color color;
  final Color? backgroundColor;
  final double minHeight;
  final double borderRadius;
  final Duration duration;
  final Curve curve;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: AnimatedValue(
        value: value.clamp(0.0, 1.0),
        duration: duration,
        curve: curve,
        delay: delay,
        builder: (context, v) => LinearProgressIndicator(
          value: v,
          minHeight: minHeight,
          backgroundColor: backgroundColor,
          valueColor: AlwaysStoppedAnimation<Color>(color),
        ),
      ),
    );
  }
}

/// A [CircularProgressIndicator] that sweeps up from zero.
class AnimatedCircularProgress extends StatelessWidget {
  const AnimatedCircularProgress({
    super.key,
    required this.value,
    required this.color,
    this.backgroundColor,
    this.strokeWidth = 6,
    this.duration = kProgressAnimationDuration,
    this.curve = kProgressAnimationCurve,
    this.delay = Duration.zero,
  });

  /// 0..1
  final double value;
  final Color color;
  final Color? backgroundColor;
  final double strokeWidth;
  final Duration duration;
  final Curve curve;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    return AnimatedValue(
      value: value.clamp(0.0, 1.0),
      duration: duration,
      curve: curve,
      delay: delay,
      builder: (context, v) => CircularProgressIndicator(
        value: v,
        strokeWidth: strokeWidth,
        backgroundColor: backgroundColor,
        valueColor: AlwaysStoppedAnimation<Color>(color),
      ),
    );
  }
}

/// Counts a number up from zero, the way a web dashboard tallies a stat.
///
/// Takes a [builder] rather than styling text itself so it can sit inside the
/// app's existing TitleText/SubTitleText widgets without changing their look.
class AnimatedCounter extends StatelessWidget {
  const AnimatedCounter({
    super.key,
    required this.value,
    required this.builder,
    this.duration = kProgressAnimationDuration,
    this.curve = kProgressAnimationCurve,
    this.delay = Duration.zero,
    this.animateOnInit = true,
  });

  final num value;

  /// Receives the already-rounded interim value each frame.
  final Widget Function(BuildContext context, int value) builder;
  final Duration duration;
  final Curve curve;
  final Duration delay;

  /// When false, the initial value is shown immediately without animating.
  /// The animation only plays when [value] changes afterwards.
  final bool animateOnInit;

  @override
  Widget build(BuildContext context) {
    return AnimatedValue(
      value: value.toDouble(),
      duration: duration,
      curve: curve,
      delay: delay,
      animateOnInit: animateOnInit,
      builder: (context, v) => builder(context, v.round()),
    );
  }
}
