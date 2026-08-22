// import 'package:easy_localization/easy_localization.dart';
// import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
// import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
// import 'package:el_moasser_app/generated/assets.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
//
// import '../../../../core/constants/dimensions_constants.dart';
// import '../../../../core/theming/widgets/title_text.dart';
//
// class GeneralEvaluationCard extends StatelessWidget {
//   const GeneralEvaluationCard({super.key});
//
//
//   @override
//   Widget build(BuildContext context) {
//     //print(evaluationIcon);
//     return PressScale(
//       onTap: () {
//         // showModalBottomSheet(
//         //   context: context,
//         //   isScrollControlled: true,
//         //   builder: (context) => DraggableScrollableSheet(
//         //     initialChildSize: 0.6,
//         //     // Start at 40% of screen height
//         //     minChildSize: 0.4,
//         //     // Minimum sheet height
//         //     maxChildSize: 0.8,
//         //     expand: false,
//         //
//         //     builder: (context, scrollController) {
//         //       return EmptyWidget(
//         //         iconUrl: noContent,
//         //         title: "no_content_title".tr(),
//         //         subtitle: "no_content".tr(),
//         //         haveButton: false,
//         //       );
//         //     },
//         //   ),
//         // );
//       },
//       child: Container(
//         //   height: 110,
//
//         padding: EdgeInsets.all(edge ),
//         margin: EdgeInsets.symmetric(horizontal: edge),
//         decoration: BoxDecoration(
//           color: mainBlueColor,
//           borderRadius: BorderRadius.circular(radiusInner),
//         ),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Image.asset(Assets.imagesEvaluationOnSubject,width: 70,),
//             SizedBox(width: edge / 2),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   TitleText(
//                     text: "test_subject".tr(),
//                     color: whiteColor,
//                     fontSize: 16,
//                     align: TextAlign.start,
//                   ),
//                   SizedBox(height: edge / 4),
//                   SubTitleText(
//                     text: "test_subject_des".tr(),
//                     color: whiteColor,
//                     fontSize: 16,
//                     align: TextAlign.start,
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(
//               width: edge / 2,
//             ),
//             Transform.rotate(
//               angle: !(context.locale.languageCode=="ar") ? 3.14 : 0,
//               child: SvgPicture.asset(
//                 Assets.svgsGoArrow,
//                 colorFilter: ColorFilter.mode(whiteColor, BlendMode.srcIn),
//                 width: 20,
//                 height: 20,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
