// import 'package:easy_localization/easy_localization.dart';
// import 'package:el_moasser_app/core/theming/widgets/loader.dart';
// import 'package:el_moasser_app/features/subjects/logic/subject_cubit.dart';
// import 'package:el_moasser_app/features/subjects/logic/subject_states.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import '../../../../core/constants/dimensions_constants.dart';
// import '../../../../core/theming/managers/color_manager.dart';
// import '../../../../core/theming/widgets/go_button.dart';
// import '../../../../core/theming/widgets/inner_app_bar.dart';
//
// class BubbleSheetResult extends StatefulWidget {
//   const BubbleSheetResult({super.key});
//
//   @override
//   State<BubbleSheetResult> createState() => _BubbleSheetResultState();
// }
//
// class _BubbleSheetResultState extends State<BubbleSheetResult> {
//
//   @override
//   void initState() {
//     context.read<SubjectCubit>().scanWithGoogleKitToWebP();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: InnerAppBar(
//         title: "evaluation_result".tr(),
//         backBt: true,
//         backGroundColor: whiteColor,
//       ),
//       body: SizedBox.expand(
//           child: BlocBuilder<SubjectCubit, SubjectStates>(
//         buildWhen: (prev, cur) => prev != cur,
//         builder: (context, state) {
//           return state.whenOrNull(
//                 success: (image) {
//                   return Center(
//                     child: InteractiveViewer(
//                       panEnabled: false,
//                       minScale: 0.5,
//                       maxScale: 4.0,
//                       child: context.read<SubjectCubit>().resultWidget??SizedBox(),
//                     ),
//                   );
//                 },
//                 error: (error) {
//                   //context.pop();
//                   return SizedBox.shrink();
//                 },
//                 loading: () => Center(
//                   child: Loader(
//                     color: mainBlueColor,
//                   ),
//                 ),
//               ) ??
//               SizedBox.shrink();
//         },
//       )),
//       bottomNavigationBar: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Padding(
//             padding: EdgeInsets.all(edge),
//             child: GoButton(
//                 fun: () {
//                   context.read<SubjectCubit>().scanWithGoogleKitToWebP();
//                 },
//                 titleKey: "take_another_image".tr()),
//           ),
//           SizedBox(height: edge),
//         ],
//       ),
//     );
//   }
// }
