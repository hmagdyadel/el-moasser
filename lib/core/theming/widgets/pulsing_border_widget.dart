// import 'package:flutter/material.dart';
//
// class PulsingBorderWidget extends StatefulWidget {
//   final Widget child;
//   final Color color;
//   final double radius;
//
//   const PulsingBorderWidget({
//     super.key,
//     required this.child,
//     required this.color,
//     required this.radius,
//   });
//
//   @override
//   State<PulsingBorderWidget> createState() => _PulsingBorderWidgetState();
// }
//
// class _PulsingBorderWidgetState extends State<PulsingBorderWidget>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 2000),
//     )..repeat();
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // Returning just the child to remove the pulse and double border effect.
//     // The pulsing border code is commented out below in case we need it later.
//     return widget.child;
//     /*
//     return AnimatedBuilder(
//       animation: _controller,
//       builder: (context, child) {
//         return Stack(
//           alignment: Alignment.center,
//           clipBehavior: Clip.none,
//           children: [
//             // First border pulse
//             Positioned.fill(
//               child: Transform.scale(
//                 scale:
//                     1.0 + (_controller.value * 0.5), // Scales from 1.0 to 1.5
//                 child: Container(
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(widget.radius),
//                     border: Border.all(
//                       color: widget.color.withValues(
//                         alpha: 1.0 - _controller.value,
//                       ),
//                       width: 2,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             // Second border pulse (delayed by 0.5)
//             Positioned.fill(
//               child: Transform.scale(
//                 scale: 1.0 + (((_controller.value + 0.5) % 1.0) * 0.5),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(widget.radius),
//                     border: Border.all(
//                       color: widget.color.withValues(
//                         alpha: 1.0 - ((_controller.value + 0.5) % 1.0),
//                       ),
//                       width: 2,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             widget.child,
//           ],
//         );
//       },
//       child: widget.child,
//     );
//     */
//   }
// }
