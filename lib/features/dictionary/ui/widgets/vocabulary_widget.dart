// import 'package:easy_localization/easy_localization.dart';
// import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
// import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
// import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
// import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
// import 'package:el_moasser_app/generated/assets.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
//
// class VocabularyWidget extends StatelessWidget {
//   final String titleKey;
//   final List<Map<String, String>> items;
//   final Set<int> visibleIndices;
//   final void Function(int index) onToggleVisibility;
//   final Color headerColor;
//   final Color backgroundColor;
//   final Color dividerColor;
//   final void Function(int index) onPlayAudio;
//   final int? playingIndex;
//   final int? loadingIndex;
//
//   const VocabularyWidget({
//     super.key,
//     required this.titleKey,
//     required this.items,
//     this.headerColor = mainBlueColor,
//     this.backgroundColor = blue50,
//     this.dividerColor = blue200,
//     required this.visibleIndices,
//     required this.onToggleVisibility,
//     required this.onPlayAudio,
//     this.playingIndex,
//     this.loadingIndex,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.all(16),
//       child: Column(
//         children: [
//           Container(
//             padding: EdgeInsets.symmetric(
//               horizontal: edge * 0.5,
//               vertical: edge * 0.3,
//             ),
//             decoration: BoxDecoration(
//               color: headerColor,
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(radiusInner),
//                 topRight: Radius.circular(radiusInner),
//               ),
//             ),
//             child: Row(
//               children: [
//                 SubTitleText(
//                   text: titleKey.tr(),
//                   fontSize: 16,
//                   color: whiteColor,
//                 ),
//                 SizedBox(width: edge / 2),
//                 SubTitleText(text: "words", fontSize: 14, color: whiteColor),
//               ],
//             ),
//           ),
//           // Items List
//           ClipRRect(
//             borderRadius: BorderRadius.only(
//               bottomLeft: Radius.circular(radiusInner),
//               bottomRight: Radius.circular(radiusInner),
//             ),
//             child: Container(
//               color: backgroundColor,
//               child: ListView.separated(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemCount: items.length,
//                 itemBuilder: (context, index) {
//                   final item = items[index];
//                   final isVisible = visibleIndices.contains(index);
//                   return Container(
//                     padding: EdgeInsets.symmetric(
//                       horizontal: edge * 0.5,
//                       // vertical: edge * 0.4,
//                     ),
//                     decoration: BoxDecoration(
//                       borderRadius: index == items.length - 1
//                           ? BorderRadius.only(
//                               bottomLeft: Radius.circular(radiusInner),
//                               bottomRight: Radius.circular(radiusInner),
//                             )
//                           : null,
//                     ),
//                     child: Row(
//                       children: [
//                         Expanded(
//                           child: TitleText(
//                             text: item['en'] ?? '',
//                             fontSize: 16,
//                             color: mainBlueColor,
//                             align: TextAlign.start,
//                           ),
//                         ),
//                         GestureDetector(
//                           onTap: () => onToggleVisibility(index),
//                           child: isVisible
//                               ? SubTitleText(
//                                   text: item['ar'] ?? '',
//                                   fontSize: 16,
//                                   color: blue500,
//                                 )
//                               : Container(
//                                   padding: EdgeInsets.symmetric(
//                                     horizontal: edge * 0.5,
//                                     vertical: edge * 0.5,
//                                   ),
//                                   child: SvgPicture.asset(
//                                     Assets.svgsCloseEye,
//                                     colorFilter: ColorFilter.mode(
//                                       blue200,
//                                       BlendMode.srcIn,
//                                     ),
//                                   ),
//                                 ),
//                         ),
//                         PressScale(
//                           onTap: () => onPlayAudio(index),
//                           child: Container(
//                             padding: EdgeInsets.symmetric(
//                               horizontal: edge * 0.5,
//                               vertical: edge * 0.5,
//                             ),
//                             child: _buildAudioIcon(index),
//                           ),
//                         ),
//                         SizedBox(width: edge / 4),
//                       ],
//                     ),
//                   );
//                 },
//                 separatorBuilder: (context, index) {
//                   // No divider after the last item
//                   if (index < items.length - 1) {
//                     return Divider(color: dividerColor, height: 1);
//                   }
//                   return const SizedBox.shrink();
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildAudioIcon(int index) {
//     if (loadingIndex == index) {
//       return SizedBox(
//         width: 24,
//         height: 24,
//         child: CircularProgressIndicator(
//           color: mainBlueColor,
//           strokeWidth: 2.5,
//         ),
//       );
//     }
//
//     if (playingIndex == index) {
//       return SvgPicture.asset(Assets.svgsPauseVoice, width: 24, height: 24);
//     }
//
//     return Transform.rotate(
//       angle: 0,
//       child: SvgPicture.asset(Assets.svgsVolume, width: 24, height: 24),
//     );
//   }
// }
