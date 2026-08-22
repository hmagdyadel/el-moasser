import 'package:flutter/material.dart';

/// Reveals a child by sliding it down from above while fading it in, after a
/// per-item delay.
///
/// Built for accordion contents: the parent expands and its rows cascade in one
/// after another instead of appearing together. The delay is applied inside the
/// animation rather than with a Timer so a row that is disposed mid-cascade
/// (the user collapsing again straight away) cannot fire a callback into a
/// dead State.
class StaggeredReveal extends StatefulWidget {
  const StaggeredReveal({
    super.key,
    required this.child,
    required this.index,
    this.delayPerItem = const Duration(milliseconds: 70),
    this.duration = const Duration(milliseconds: 320),
    this.maxStaggeredItems = 12,
    this.slideFrom = 0.25,
  });

  final Widget child;
  final int index;

  /// Gap between one row starting and the next.
  final Duration delayPerItem;

  /// How long a single row takes once it starts.
  final Duration duration;

  /// Rows past this index all start together. Without a cap, a long chapter
  /// would leave the last rows waiting seconds before they appear.
  final int maxStaggeredItems;

  /// Start offset as a fraction of the row's own height, negative being above.
  final double slideFrom;

  @override
  State<StaggeredReveal> createState() => _StaggeredRevealState();
}

class _StaggeredRevealState extends State<StaggeredReveal> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();

    final step = widget.index.clamp(0, widget.maxStaggeredItems);
    final delay = widget.delayPerItem * step;

    // One controller spanning delay + duration, with the visible part mapped
    // onto the tail via an Interval. This keeps the whole cascade on the ticker
    // instead of scheduling timers per row.
    final total = delay + widget.duration;
    _controller = AnimationController(vsync: this, duration: total);

    final begin = total.inMicroseconds == 0 ? 0.0 : delay.inMicroseconds / total.inMicroseconds;

    final curved = CurvedAnimation(
      parent: _controller,
      curve: Interval(begin, 1.0, curve: Curves.easeOutCubic),
    );

    _fade = curved;
    _slide = Tween<Offset>(
      begin: Offset(0, -widget.slideFrom),
      end: Offset.zero,
    ).animate(curved);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}
