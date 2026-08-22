// import 'package:easy_localization/easy_localization.dart';
// import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
// import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
// import 'package:el_moasser_app/core/theming/widgets/drag_handle.dart';
// import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
// import 'package:el_moasser_app/generated/assets.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
//
// import '../../data/model/exams_response.dart';
// import '../../../../core/helpers/extensions.dart';
// import '../../logic/exams_list/exams_cubit.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// void showExamActionsBottomSheet(
//   BuildContext context, {
//   required ExamModel examDetails,
// }) {
//   final cubit = context.read<ExamsCubit>();
//   showModalBottomSheet(
//     context: context,
//     backgroundColor: Colors.transparent,
//     isScrollControlled: true,
//     builder: (_) => BlocProvider.value(
//       value: cubit,
//       child: _ExamActionsBottomSheet(examDetails: examDetails),
//     ),
//   );
// }
//
// class _ExamActionsBottomSheet extends StatelessWidget {
//   final ExamModel examDetails;
//
//   const _ExamActionsBottomSheet({required this.examDetails});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.only(
//         bottom: MediaQuery.of(context).viewInsets.bottom,
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(radius * 1.5),
//           topRight: Radius.circular(radius * 1.5),
//         ),
//         child: Container(
//           padding: EdgeInsets.all(edge),
//           color: whiteColor,
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               DragHandle(),
//               SizedBox(height: edge * 0.4),
//               if (examDetails.isArchived == true) ...[
//                 _actionTile(
//                   icon: Assets.svgsRestoreCourse,
//                   label: "restore_from_archive".tr(),
//                   onTap: () {
//                     context.read<ExamsCubit>().restoreExam(examDetails);
//                     context.pop();
//                   },
//                 ),
//                 SizedBox(height: edge * 0.4),
//                 _actionTile(
//                   icon: Assets.svgsDeleteIcon,
//                   label: "delete".tr(),
//                   iconColor: mainRedColor,
//                   onTap: () {
//                     context.read<ExamsCubit>().deleteExam(examDetails);
//                     context.pop();
//                   },
//                 ),
//               ] else ...[
//                 _actionTile(
//                   icon: Assets.svgsPin,
//                   label: "edit_quiz_data".tr(),
//                   onTap: () {
//                     context.pop();
//                     // No backend endpoint / edit screen for quizzes yet.
//                     context.showSuccessToast("action_coming_soon".tr());
//                   },
//                 ),
//                 SizedBox(height: edge * 0.4),
//                 _actionTile(
//                   icon: Assets.svgsResendHomework,
//                   label: "resend".tr(),
//                   onTap: () {
//                     context.pop();
//                     // No backend endpoint for resending quizzes yet.
//                     context.showSuccessToast("action_coming_soon".tr());
//                   },
//                 ),
//                 SizedBox(height: edge * 0.4),
//                 _actionTile(
//                   icon: Assets.svgsArchive,
//                   label: "add_to_archive".tr(),
//                   onTap: () {
//                     context.read<ExamsCubit>().archiveExam(examDetails);
//                     context.pop();
//                   },
//                 ),
//               ],
//               SizedBox(height: edge * 1.2),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _actionTile({
//     required String icon,
//     required String label,
//     required VoidCallback onTap,
//     Color iconColor = blue800,
//   }) {
//     return PressScale(
//       onTap: onTap,
//       child: Container(
//         padding: EdgeInsets.all(edge * 0.8),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(radiusInput),
//           color: blue50,
//         ),
//         child: Row(
//           children: [
//             SvgPicture.asset(
//               icon,
//               colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
//             ),
//             SizedBox(width: edge * 0.5),
//             SubTitleText(text: label, fontSize: 16, color: blue800),
//           ],
//         ),
//       ),
//     );
//   }
// }
