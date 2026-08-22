// import 'package:flutter/material.dart';
//
// import '../../../../core/constants/dimensions_constants.dart';
// import '../../../../core/theming/managers/color_manager.dart';
// import '../../../../core/theming/widgets/subtitle_text.dart';
//
// class SelectionButton extends StatelessWidget {
//   final String text;
//   final bool isSelected;
//   final VoidCallback onTap;
//
//   const SelectionButton({
//     super.key,
//     required this.text,
//     required this.isSelected,
//     required this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return IntrinsicWidth(
//       child: PressScale(
//         onTap: onTap,
//         child: Container(
//           height: 50,
//           alignment: Alignment.center,
//           padding: EdgeInsets.symmetric(
//             horizontal: edge / 1.5,
//             vertical: edge / 3,
//           ),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(radiusInput),
//             border: Border.all(
//               color: isSelected ? mainBlueColor : blue300,
//               width: 1,
//             ),
//           ),
//           child: SubTitleText(
//             text: text,
//             color: isSelected ? mainBlueColor : blue300,
//           ),
//         ),
//       ),
//     );
//   }
// }