// import 'package:easy_localization/easy_localization.dart';
// import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
//
// import '../../../../core/constants/dimensions_constants.dart';
// import '../../../../core/constants/string_constants.dart';
// import '../../../../core/theming/widgets/subtitle_text.dart';
// import '../../../../core/theming/widgets/title_text.dart';
//
// class IntroWidget extends StatelessWidget {
//   const IntroWidget({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 122.h,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         shrinkWrap: true,
//         itemCount: 2,
//         itemBuilder: (context, index) {
//           return Row(
//             children: [
//               Container(
//                 width: 300.w, // Set a fixed width for the container
//                 padding: EdgeInsets.only(
//                   // top: edge * 0.5,
//                   // bottom: edge * 0.5,
//                   left: !(context.locale.languageCode=="ar") ? 0 : edge,
//                   right: !(context.locale.languageCode=="ar") ? edge : 0,
//                 ),
//                 decoration: BoxDecoration(
//                   color: blue50,
//                   borderRadius: BorderRadius.circular(radiusInner),
//                 ),
//                 child: Row(
//                   children: [
//                     Transform.rotate(angle: !(context.locale.languageCode=="ar") ? 3.14 : 0, child: SvgPicture.asset(videoIcon)),
//                     SizedBox(width: 8.w), // Add spacing between icon and text
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           TitleText(
//                             text: "intro_about_physics".tr(),
//                             fontSize: 16,
//                             color: mainBlueColor,
//                             align: TextAlign.start,
//                           ),
//                           SizedBox(height: edge / 4),
//                           SubTitleText(
//                             text: "watch_video".tr(),
//                             fontSize: 14,
//                             color: mainBlueColor,
//                             align: TextAlign.start,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(width: edge / 2),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }
