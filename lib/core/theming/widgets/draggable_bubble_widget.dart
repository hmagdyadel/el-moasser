import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// A draggable bubble widget like the Facebook Messenger chat head.
/// Must be placed inside a [Stack] widget with [StackFit.expand].
///
/// The bubble starts at the bottom-start corner (respecting RTL)
/// and can be dragged anywhere on screen.
class DraggableBubbleWidget extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final Size bubbleSize;

  const DraggableBubbleWidget({
    super.key,
    required this.child,
    this.onTap,
    this.bubbleSize = const Size(70, 70),
  });

  @override
  State<DraggableBubbleWidget> createState() => _DraggableBubbleWidgetState();
}

class _DraggableBubbleWidgetState extends State<DraggableBubbleWidget> {
  Offset? _position;
  final double _padding = 24.0; // Keeps pulse border completely visible

  Size _getParentStackSize() {
    final renderStack = context.findAncestorRenderObjectOfType<RenderStack>();
    if (renderStack != null && renderStack.hasSize) {
      return renderStack.size;
    }
    return MediaQuery.sizeOf(context);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _position != null) return;
      final stackSize = _getParentStackSize();
      final isRtl = Directionality.of(context) == TextDirection.rtl;

      setState(() {
        _position = Offset(
          isRtl
              ? stackSize.width - widget.bubbleSize.width - _padding
              : _padding,
          stackSize.height - widget.bubbleSize.height - 30,
        );
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_position == null) return const SizedBox.shrink();

    return Positioned(
      left: _position!.dx,
      top: _position!.dy,
      child: GestureDetector(
        onTap: () => widget.onTap?.call(),
        onPanUpdate: (details) {
          final stackSize = _getParentStackSize();
          setState(() {
            _position = Offset(
              (_position!.dx + details.delta.dx).clamp(
                _padding,
                stackSize.width - widget.bubbleSize.width - _padding,
              ),
              (_position!.dy + details.delta.dy).clamp(
                _padding,
                stackSize.height - widget.bubbleSize.height - _padding,
              ),
            );
          });
        },
        child: widget.child,
      ),
    );
  }
}
