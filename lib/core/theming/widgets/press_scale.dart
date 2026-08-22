import 'dart:async';

import 'package:flutter/material.dart';

/// Shrinks its child while held down, then springs back on release.
///
/// Extracted from [XButton] so cards and buttons share one press feel instead
/// of each re-implementing the pressed-state bookkeeping.
class PressScale extends StatefulWidget {
  const PressScale({
    super.key,
    required this.child,
    this.onTap,
    this.scale = 0.94,
    this.duration = const Duration(milliseconds: 90),
    this.releaseDuration = const Duration(milliseconds: 260),
    this.curve = Curves.easeOutCubic,
    this.releaseCurve = Curves.easeOutBack,
    this.behavior = HitTestBehavior.opaque,
  });

  final Widget child;

  /// A null callback leaves the child inert: no press feedback either, so a
  /// disabled card does not appear tappable.
  final VoidCallback? onTap;

  final double scale;

  /// Time to shrink. Deliberately short: the press should register instantly.
  final Duration duration;

  /// Time to spring back, which is where the motion is actually watched, so it
  /// can afford to be slower than the press.
  final Duration releaseDuration;

  /// Curve on the way down. Not an overshoot curve — [Curves.easeOutBack]
  /// starts slowly, so on a fast tap the scale barely moved before the release
  /// retargeted it and the whole effect went unnoticed.
  final Curve curve;

  /// Curve on the way back up, where a little overshoot reads as springy.
  final Curve releaseCurve;

  final HitTestBehavior behavior;

  @override
  State<PressScale> createState() => _PressScaleState();
}

/// Lets a nested [PressScale] tell its ancestors to stay still.
///
/// Cards commonly hold their own buttons (an options menu, a bookmark toggle).
/// Flutter's gesture arena already ensures only the innermost handler fires,
/// but press feedback is applied on tap-down, before the arena resolves — so
/// without this both the button and the whole card would shrink together.
class _PressScaleScope extends InheritedWidget {
  const _PressScaleScope({required this.onChildPressed, required super.child});

  final ValueChanged<bool> onChildPressed;

  @override
  bool updateShouldNotify(_PressScaleScope oldWidget) => false;
}

class _PressScaleState extends State<PressScale> {
  bool _pressed = false;

  /// Set while a descendant PressScale is held, which suppresses our own
  /// animation for that gesture.
  bool _childPressed = false;

  /// When the current press started, so a fast tap can still be held down long
  /// enough to be seen.
  DateTime? _pressedAt;
  Timer? _releaseTimer;

  @override
  void dispose() {
    _releaseTimer?.cancel();
    super.dispose();
  }

  void _setPressed(bool value) {
    if (widget.onTap == null) return;

    if (value) {
      _releaseTimer?.cancel();
      _pressedAt = DateTime.now();
      _apply(true);
      _notifyAncestor(true);
      return;
    }

    // Releasing: a tap is often shorter than the shrink itself, and retargeting
    // the animation mid-flight makes the card twitch instead of visibly press.
    // Hold the pressed state until the shrink has actually played out.
    final held = _pressedAt == null
        ? Duration.zero
        : DateTime.now().difference(_pressedAt!);
    final remaining = widget.duration - held;

    if (remaining <= Duration.zero) {
      _apply(false);
      _notifyAncestor(false);
      return;
    }

    _releaseTimer?.cancel();
    _releaseTimer = Timer(remaining, () {
      if (!mounted) return;
      _apply(false);
      _notifyAncestor(false);
    });
  }

  void _apply(bool value) {
    if (_pressed == value) return;
    setState(() => _pressed = value);
  }

  void _notifyAncestor(bool value) {
    // Read without registering a dependency: this runs from a gesture
    // callback, and we only need the callback, never a rebuild on change.
    context.getInheritedWidgetOfExactType<_PressScaleScope>()?.onChildPressed(value);
  }

  void _onChildPressed(bool value) {
    if (_childPressed == value) return;
    setState(() => _childPressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final isPressed = _pressed && !_childPressed;
    final scale = isPressed ? widget.scale : 1.0;

    return _PressScaleScope(
      onChildPressed: _onChildPressed,
      child: Listener(
        // Raw pointer events rather than GestureDetector's onTapDown: when a
        // card and its inner button both listen, the arena defers onTapDown
        // until it picks a winner, so the button would not visibly react until
        // the finger lifted. Listener fires immediately for both, and the
        // scope above suppresses the outer one.
        onPointerDown: (_) => _setPressed(true),
        onPointerUp: (_) => _setPressed(false),
        onPointerCancel: (_) => _setPressed(false),
        child: GestureDetector(
          behavior: widget.behavior,
          onTap: widget.onTap,
          child: AnimatedScale(
            scale: scale,
            // Asymmetric on purpose: snap down, drift back.
            duration: isPressed ? widget.duration : widget.releaseDuration,
            curve: isPressed ? widget.curve : widget.releaseCurve,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
