// import 'dart:io';
//
// import 'package:easy_localization/easy_localization.dart';
// import 'package:el_moasser_app/core/constants/string_constants.dart';
// import 'package:el_moasser_app/core/helpers/extensions.dart';
// import 'package:el_moasser_app/core/routing/routes.dart';
// import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
// import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
// import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
// import 'package:el_moasser_app/features/subjects/data/model/photography_steps_model.dart';
// import 'package:el_moasser_app/features/subjects/logic/subject_cubit.dart';
// import 'package:el_moasser_app/features/subjects/logic/subject_states.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_svg/svg.dart';
//
// import '../../../../core/constants/dimensions_constants.dart';
// import '../../../../core/theming/managers/color_manager.dart';
// import '../../../../core/theming/widgets/inner_app_bar.dart';
//
// class CorrectExamsHints extends StatelessWidget {
//   const CorrectExamsHints({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: InnerAppBar(
//         title: "correct_exams".tr(),
//         backBt: true,
//         backGroundColor: whiteColor,
//       ),
//       body: SingleChildScrollView(
//         child: Container(
//           padding: EdgeInsets.all(edge),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Container(
//                 decoration: BoxDecoration(
//                   color: blue50,
//                   borderRadius: BorderRadius.circular(radiusInner),
//                 ),
//                 child: Padding(
//                   padding: EdgeInsets.all(edge),
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.start, // Aligns image and text to top
//                     children: [
//                       SvgPicture.asset(examsIcon),
//                       SizedBox(width: edge * 1.2),
//                       // Allow Column with texts to take available space and wrap
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             TitleText(
//                               text: "correct_exams_now".tr(),
//                               fontSize: 18,
//                               color: mainBlueColor,
//                               align: TextAlign.start,
//                             ),
//                             SizedBox(height: edge / 1.2),
//                             SubTitleText(
//                               text: "get_your_result".tr(),
//                               fontSize: 14,
//                               color: blue700,
//                               align: TextAlign.start,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//
//               SizedBox(
//                 height: edge,
//               ),
//               TitleText(
//                 text: "correct_photography".tr(),
//                 color: mainBlueColor,
//                 fontSize: 20,
//               ),
//               SizedBox(
//                 height: edge,
//               ),
//               ListView.builder(
//                 shrinkWrap: true,
//                 physics: NeverScrollableScrollPhysics(), // Optional: if inside another scroll view
//                 itemCount: steps.length,
//                 itemBuilder: (context, index) {
//                   return Padding(
//                     padding: EdgeInsets.only(bottom: edge),
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Container(
//                           decoration: BoxDecoration(
//                             color: secBlueColor,
//                             shape: BoxShape.circle,
//                           ),
//                           child: Padding(
//                             padding: EdgeInsets.all(edge / 1.6),
//                             child: SvgPicture.asset(
//                               steps[index].icon.toString(),
//                               width: 24, // Optional: control icon size
//                               height: 24,
//                             ),
//                           ),
//                         ),
//                         SizedBox(width: edge / 2),
//                         // Allow this column to wrap content
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               TitleText(
//                                 text: steps[index].title.toString(),
//                                 fontSize: 16,
//                                 color: blue800,
//                                 align: TextAlign.start,
//                               ),
//                               SizedBox(height: edge * 0.1),
//                               SubTitleText(
//                                 text: steps[index].subTitle.toString(),
//                                 fontSize: 16,
//                                 color: blue800,
//                                 align: TextAlign.start,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               )
//
//             ],
//           ),
//         ),
//       ),
//       bottomNavigationBar: Padding(
//         padding:  EdgeInsets.all(edge),
//         child: BlocConsumer<SubjectCubit,SubjectStates>(
//             builder: (context,state ){
//               return GoButton(
//                   fun: (){
//                     //context.read<SubjectCubit>().scanWithGoogleKitToWebP();
//                     if(Platform.isAndroid){
//                       context.pushReplacementNamed(Routes.bubbleSheetResult);
//
//                     }
//                     else if(Platform.isIOS){
//                       context.pushReplacementNamed(Routes.bubbleSheetResultIos);
//
//                     }
//                   },
//                   titleKey: "takeImage".tr(),
//                 loading: state is Loading,
//               );
//             },
//             listener: (context,state ){
//               state.whenOrNull(
//                 success: (response){
//                   context.pushReplacementNamed(Routes.bubbleSheetResult);
//                 },
//
//               );
//             },
//
//         ),
//       ),
//     );
//   }
// }
//
// List<PhotographySteps> steps = [
//   PhotographySteps(
//       id: 1,
//       title: "put_paper".tr(),
//       subTitle: "avoid_shadows".tr(),
//       icon: brightnessIcon),
//   PhotographySteps(
//       id: 2,
//       title: "capture_photo".tr(),
//       subTitle: "avoid_shaking2".tr(),
//       icon: captureImageIcon),
//   PhotographySteps(
//       id: 3,
//       title: "stabilize_your_hand".tr(),
//       subTitle: "avoid_shaking".tr(),
//       icon: handIcon),
//   PhotographySteps(
//       id: 4,
//       title: "corrected_automatic".tr(),
//       subTitle: "wait_moments".tr(),
//       icon: documentIcon),
// ];
