// import 'package:easy_localization/easy_localization.dart';
// import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
//
// import '../../../../core/theming/managers/color_manager.dart';
// import '../../../../core/theming/widgets/subtitle_text.dart';
// import '../../../../core/theming/widgets/title_text.dart';
// import '../../../../generated/assets.dart';
//
// class CompletingContainer extends StatelessWidget {
//   const CompletingContainer({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding:  EdgeInsets.symmetric(
//         horizontal: edge
//       ),
//       child: Container(
//         decoration: BoxDecoration(
//             color: blue50, borderRadius: BorderRadius.circular(radiusInput)),
//             padding: EdgeInsets.only(
//               top: edge * 0.8,
//               right: edge ,
//               bottom: edge ,
//               left: edge
//             ),
//         child: Row(
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 TitleText(
//                   text: "completing_what_you_left".tr(),
//                   fontSize: 16,
//                   color: mainBlueColor,
//                 ),
//                 SizedBox(
//                   height: edge / 3,
//                 ),
//                 SubTitleText(
//                   text: "subject_teacher_name".tr(),
//                 )
//               ],
//             ),
//             Spacer(),
//             SvgPicture.asset(Assets.svgsPlayVideo)
//           ],
//         ),
//       ),
//     );
//   }
// }
