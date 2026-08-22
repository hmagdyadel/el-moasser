// import 'package:flutter/material.dart';
// import 'package:skeletonizer/skeletonizer.dart';
//
// import '../../../../core/constants/dimensions_constants.dart';
// import '../../../../core/theming/managers/color_manager.dart';
// import '../../../../core/theming/widgets/subtitle_text.dart';
// import '../../../../core/theming/widgets/title_text.dart';
//
// class SelectionSkeleton extends StatelessWidget {
//   final String title;
//
//   const SelectionSkeleton({
//     super.key,
//     required this.title,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     String name = 'asd';
//     return Skeletonizer(
//       enabled: true,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(height: edge),
//           TitleText(
//             text: title,
//             fontSize: 16,
//             color: blue800,
//             align: TextAlign.start,
//           ),
//           SizedBox(height: edge / 4),
//           Wrap(
//             spacing: edge / 2,
//             runSpacing: edge / 2,
//             alignment: WrapAlignment.start,
//             children: List.generate(3, (index) {
//               name = "$name new";
//               return IntrinsicWidth(
//                 child: Container(
//                   height: 50,
//                   alignment: Alignment.center,
//                   padding: EdgeInsets.symmetric(
//                     horizontal: edge / 1.5,
//                     vertical: edge / 3,
//                   ),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(radiusInput),
//                     border: Border.all(color: blue300, width: 1),
//                   ),
//                   child: SubTitleText(text: name, color: blue300),
//                 ),
//               );
//             }),
//           )
//         ],
//       ),
//     );
//   }
// }