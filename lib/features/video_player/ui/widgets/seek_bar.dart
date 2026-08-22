import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:flutter/material.dart';
class SeekBar extends StatefulWidget {
  const SeekBar({
    super.key,
    required this.currentPosition,
    required this.totalDuration,
    required this.chapters,
    required this.canSeek,
    this.onSeekTo,
  });

  final int currentPosition;
  final int totalDuration;
  final List<int> chapters; // chapter start times (seconds)
  final bool canSeek;
  final Function(Duration)? onSeekTo;

  @override
  State<SeekBar> createState() => _SeekBarState();
}

class _SeekBarState extends State<SeekBar> {
  /// Set while the user is actively dragging.
  double? _dragPercent;

  /// Holds the drag position after the user lifts their finger.
  /// Cleared by [didUpdateWidget] once `currentPosition` changes,
  /// preventing the thumb from snapping back before the cubit catches up.
  double? _committedPercent;

  /// The `currentPosition` value at drag-commit time, used to detect
  /// when the cubit state has actually updated.
  int? _positionAtCommit;

  @override
  void didUpdateWidget(SeekBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_committedPercent != null &&
        _positionAtCommit != null &&
        widget.currentPosition != _positionAtCommit) {
      setState(() {
        _committedPercent = null;
        _positionAtCommit = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double progressPercent = widget.totalDuration > 0
        ? (widget.currentPosition / widget.totalDuration).clamp(0.0, 1.0)
        : 0.0;

    // Priority: active drag > committed (held) > live position.
    if (_dragPercent != null) {
      progressPercent = _dragPercent!;
    } else if (_committedPercent != null) {
      progressPercent = _committedPercent!;
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final fullWidth = constraints.maxWidth;
        const thumbRadius = 9.0;

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onHorizontalDragStart: widget.canSeek
              ? (details) {
                  setState(() {
                    _committedPercent = null;
                    _positionAtCommit = null;
                    _dragPercent =
                        (details.localPosition.dx / fullWidth).clamp(0.0, 1.0);
                  });
                }
              : null,
          onHorizontalDragUpdate: widget.canSeek
              ? (details) {
                  setState(() {
                    _dragPercent =
                        (details.localPosition.dx / fullWidth).clamp(0.0, 1.0);
                  });
                }
              : null,
          onHorizontalDragEnd: widget.canSeek
              ? (details) {
                  if (_dragPercent != null && widget.onSeekTo != null) {
                    final seconds =
                        (widget.totalDuration * _dragPercent!).toInt();
                    setState(() {
                      _committedPercent = _dragPercent;
                      _positionAtCommit = widget.currentPosition;
                      _dragPercent = null;
                    });
                    widget.onSeekTo!(Duration(seconds: seconds));
                  } else {
                    setState(() => _dragPercent = null);
                  }
                }
              : null,
          onTapDown: widget.canSeek
              ? (details) {
                  final percent =
                      (details.localPosition.dx / fullWidth).clamp(0.0, 1.0);
                  if (widget.onSeekTo != null) {
                    final seconds = (widget.totalDuration * percent).toInt();
                    setState(() {
                      _committedPercent = percent;
                      _positionAtCommit = widget.currentPosition;
                    });
                    widget.onSeekTo!(Duration(seconds: seconds));
                  }
                }
              : null,
          child: SizedBox(
            height: thumbRadius * 2,
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [

                /// 1️⃣ Background
                Container(
                  width: fullWidth,
                  height: 5,
                  decoration: BoxDecoration(
                    color: blue200,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),

                /// 2️⃣ Chapter Dividers
                ...widget.chapters.map((chapterTime) {
                  final percent = (chapterTime / widget.totalDuration)
                      .clamp(0.0, 1.0);

                  return Positioned(
                    left: fullWidth * percent,
                    child: Container(
                      width: 8,
                      height: 5,
                      color: blue900,
                    ),
                  );
                }),

                /// 3️⃣ Played Portion
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.linear,
                  width: fullWidth * progressPercent,
                  height: 5,
                  decoration: BoxDecoration(
                    color: mainRedColor,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),

                /// 4️⃣ Thumb
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.linear,
                  left: (fullWidth * progressPercent) - thumbRadius,
                  child: CircleAvatar(
                    radius: thumbRadius,
                    backgroundColor: mainRedColor,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
