// import 'package:easy_localization/easy_localization.dart';
// import 'package:el_moasser_app/core/helpers/extensions.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_svg/flutter_svg.dart';
//
// import '../../../../core/constants/dimensions_constants.dart';
// import '../../../../core/constants/string_constants.dart';
// import '../../../../core/routing/routes.dart';
// import '../../../../core/theming/managers/color_manager.dart';
// import '../../../../core/theming/widgets/subtitle_text.dart';
// import '../../../../core/theming/widgets/title_text.dart';
// import '../../../exams/logic/exams_cubit.dart';
//
// class EndExerciseContainer extends StatelessWidget {
//   final int subjectId;
//   const EndExerciseContainer({super.key, required this.subjectId});
//
//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       flex: 2,
//       child: PressScale(
//         onTap: () {
//           context.read<ExamsCubit>().optionalFilter=subjectId;
//           context.pushNamedAndRemoveUntil(Routes.landingScreen, predicate: false,arguments: 1);
//         },
//         child: Container(
//           //height: 116.h,
//
//           padding: EdgeInsets.all(edge / 2),
//           decoration: BoxDecoration(
//             color: secBlueColor,
//             borderRadius: BorderRadius.circular(radiusInner),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisAlignment: MainAxisAlignment.center,
//             // Align text to the start
//             children: [
//               TitleText(
//                 text: "end_exercises".tr(),
//                 color: blue800,
//                 fontSize: 18,
//                 align: TextAlign.start,
//               ),
//
//               SizedBox(height: edge / 2),
//               // Wrapping subtitle text
//               Row(
//                 children: [
//                   Expanded(
//                     child: SubTitleText(
//                       text: "improve_level".tr(),
//                       align: TextAlign.start,
//                     ),
//                   ),
//                   Transform.rotate(
//                       angle: !(context.locale.languageCode=="ar") ? 3.14 : 0,
//                       child: SvgPicture.asset(bigArrowLeft))
//                 ],
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
