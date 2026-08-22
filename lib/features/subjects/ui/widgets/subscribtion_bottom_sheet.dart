// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
//
// import '../../../../core/constants/dimensions_constants.dart';
// import '../../../../core/constants/string_constants.dart';
// import '../../../../core/theming/managers/color_manager.dart';
// import '../../../../core/theming/widgets/go_button.dart';
// import '../../../../core/theming/widgets/subtitle_text.dart';
// import '../../../../core/theming/widgets/title_text.dart';
//
//
// void subscribtionBottomSheet(BuildContext context) {
//   showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       builder: (_) {
//         return Container(
//           padding: EdgeInsets.all(edge),
//           width: width.w,
//           child: ConstrainedBox(
//             constraints: BoxConstraints(
//               maxHeight: 0.60 * height.h,
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 TitleText(
//                   text: "subscribe_now_title".tr(),
//                   fontSize: 18,
//                   color: mainOrangeColor,
//                 ),
//                 SizedBox(height: edge / 1.1),
//                 Container(
//                   decoration: BoxDecoration(
//                       color: blue50,
//                       borderRadius: BorderRadius.circular(radiusInput)),
//                   child: Column(
//                     children: [
//                       Row(
//                         children: [
//                           SvgPicture.asset(rightOrangeIcon),
//                           SizedBox(
//                             width: edge / 2,
//                           ),
//                           SubTitleText(text: "learning_videos".tr())
//                         ],
//                       ),
//                       Row(
//                         children: [
//                           SvgPicture.asset(rightOrangeIcon),
//                           SizedBox(
//                             width: edge / 2,
//                           ),
//                           SubTitleText(text: "general_library".tr())
//                         ],
//                       ),
//                       Row(
//                         children: [
//                           SvgPicture.asset(rightOrangeIcon),
//                           SizedBox(
//                             width: edge / 2,
//                           ),
//                           SubTitleText(text: "big_collection".tr())
//                         ],
//                       ),
//                       SizedBox(height: edge * 0.75),
//                       GoButton(fun: (){}, titleKey: "subscribe_now_title".tr(),btColor: mainOrangeColor,),
//                       SizedBox(height: edge * 2.6),
//
//                     ],
//                   ),
//                 )
//               ],
//             ),
//           ),
//         );
//       });
// }
