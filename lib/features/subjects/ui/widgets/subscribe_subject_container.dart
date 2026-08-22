// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
//
// import '../../../../core/constants/dimensions_constants.dart';
// import '../../../../core/theming/managers/color_manager.dart';
// import '../../../../core/theming/widgets/subtitle_text.dart';
// import '../../../../core/theming/widgets/title_text.dart';
//
// class SubscribeSubjectContainer extends StatelessWidget {
//   final String? title;
//   final String? subtitle;
//   final Color? color;
//   final String? image;
//   final Function? onTap;
//
//   const SubscribeSubjectContainer(
//       {super.key,
//       required this.title,
//       required this.subtitle,
//       required this.onTap,
//       required this.color,
//       this.image});
//
//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       flex: 2,
//       child: PressScale(
//         onTap: () => onTap!(),
//         child: Container(
//           padding: EdgeInsets.symmetric(
//               horizontal: edge * 0.5, vertical: edge * 0.5),
//           decoration: BoxDecoration(
//             color: color,
//             borderRadius: BorderRadius.circular(radiusInner),
//           ),
//           child: Row(
//             children: [
//               if (image != null)
//                 SvgPicture.asset(
//                   image!,
//                 ),
//               if (image != null)
//                 SizedBox(
//                   width: edge / 2,
//                 ),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   // Align text to the start
//                   children: [
//                     TitleText(
//                       text: title.toString(),
//                       color: blue800,
//                       fontSize: 18,
//                       align: TextAlign.start,
//                     ),
//                     SizedBox(
//                       height: edge / 2,
//                     ),
//                     SubTitleText(
//                       text: subtitle.toString(),
//                       align: TextAlign.start,
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
