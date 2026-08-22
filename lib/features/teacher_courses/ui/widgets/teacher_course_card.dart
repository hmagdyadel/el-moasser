// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../../core/constants/dimensions_constants.dart';
// import '../../../../core/models/subscribers_model.dart';
// import '../../../../core/theming/managers/color_manager.dart';
// import '../../../../core/theming/widgets/safe_image_widget.dart';
// import '../../../../core/theming/widgets/subscribers_avatars_widget.dart';
// import '../../../../core/theming/widgets/subtitle_text.dart';
// import '../../../../core/theming/widgets/title_text.dart';
// import '../../../subjects/data/model/subject_list_response.dart';
// import 'active_course_bottom_sheet.dart';
//
// class TeacherCourseCard extends StatelessWidget {
//   const TeacherCourseCard({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return PressScale(
//       onTap: () {
//         debugPrint("TeacherCourseCard onTap");
//         //context.pushNamed(Routes.teacherCourseScreen);
//       },
//       child: Container(
//         padding: EdgeInsets.all(edge * 0.8),
//         decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInput)),
//         child: Column(
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 TitleText(text: "اسم الكورس", color: mainBlueColor, fontSize: 16),
//                 PressScale(
//                   onTap: () {
//                     showActiveCourseBottomSheet(context);
//                   },
//                   child: Icon(Icons.more_vert, color: blue900),
//                 ),
//               ],
//             ),
//             SizedBox(height: edge * 0.3),
//             Divider(color: blue100),
//             Row(
//               children: [
//                 SafeImageWidget(
//                   imageUrl:
//                       "https://storage.gps.com.eg/assets/1777976909a4ff8bed-6bfd-40d4-8b1a-18e728065be7.webp",
//                   width: 70.h,
//                   height: 70.h,
//                   fit: BoxFit.contain,
//                 ),
//                 SizedBox(width: edge * 0.5),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     TitleText(text: "اللغة العربية", color: blue600, fontSize: 14),
//                     // '  ${widget.item.subjectName ?? ''} • ${widget.item.grade?.name ?? ''}',
//                     SubTitleText(text: "الصف الرابع الابتدائي • ترم اول", color: blue500, fontSize: 14),
//                     SizedBox(height: edge * 0.15),
//                     Row(
//                       children: [
//                         SubscribersAvatarsWidget(
//                           subscribers: [
//                             SubscriberModel(
//                               profileImage:
//                                   "https://storage.gps.com.eg/assets/1777976909a4ff8bed-6bfd-40d4-8b1a-18e728065be7.webp",
//                             ),
//                             SubscriberModel(
//                               profileImage:
//                                   "https://storage.gps.com.eg/assets/1777976909a4ff8bed-6bfd-40d4-8b1a-18e728065be7.webp",
//                             ),
//                             SubscriberModel(
//                               profileImage:
//                                   "https://storage.gps.com.eg/assets/1777976909a4ff8bed-6bfd-40d4-8b1a-18e728065be7.webp",
//                             ),
//                           ],
//                           availableWidth: 80.w,
//                           sizeScale: 0.55,
//                           borderColor: mainBlueColor,
//                         ),
//                         SizedBox(width: edge * 0.15),
//                         SubTitleText(
//                           text: "students_count".tr(args: ["45"]),
//                           color: mainBlueColor,
//                           fontSize: 11,
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
