// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_quill/flutter_quill.dart';
//
// import '../../constants/dimensions_constants.dart';
// import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
// import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
//
//
//
//
// class InputTextWithEditor extends StatefulWidget {
//   const InputTextWithEditor({
//     this.title,
//     required this.controller,
//     this.maxLine,
//     this.hint,
//     this.onTapOutside,
//     super.key,
//   });
//
//   final String? title;
//   final int? maxLine;
//   final String? hint;
//   final QuillController? controller;
//   final Function? onTapOutside;
//
//   @override
//   State<InputTextWithEditor> createState() => _InputTextState();
// }
//
// class _InputTextState extends State<InputTextWithEditor> {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: width.w,
//       height: 150.h,
//       alignment: Alignment.center,
//       decoration: BoxDecoration(borderRadius: BorderRadius.circular(radiusInput)),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           if (widget.title != null)
//             SubTitleText(
//               text: widget.title ?? "",
//               fontSize: 14,
//               align: TextAlign.start,
//             ),
//           if (widget.title != null)
//             SizedBox(height: edge * 0.5),
//           Expanded(
//             child: Directionality(
//               textDirection: TextDirection.rtl,
//               child: Container(
//                 padding: EdgeInsets.symmetric(
//                   vertical: widget.maxLine != null ? 0.2 * edge : 0,
//                 ),
//                 width: width.w,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(radiusInput),
//                   border: Border.all(color: blue600, width: 1),
//                 ),
//                 child: Column(
//                   children: [
//
//                     Expanded(child: QuillSimpleToolbar(
//                       config: QuillSimpleToolbarConfig(
//                         // controller: widget.controller!,
//                         showBoldButton: true,
//                         showFontFamily: false,
//                         showBackgroundColorButton: false,
//                        // showClipboardCopy: false,
//                         showColorButton: false,
//                         showSearchButton: false,
//                         showUndo: false,
//                         showRedo: false,
//                         showQuote:false ,
//                         showLink: false,
//                         showListCheck: false,
//                         showListBullets: false,
//                         showListNumbers: false,
//                         showDividers: false,
//                         showSmallButton: false,
//                         showInlineCode: false,
//                         showIndent: false,
//                         showDirection: true,
//                         showAlignmentButtons: false,
//                        // showClipboardCut: false,
//                         showCodeBlock: false,
//                         showItalicButton: false,
//                         showLeftAlignment: false,
//                         showCenterAlignment: false,
//                         showRightAlignment: false,
//                         showJustifyAlignment: false,
//                         showHeaderStyle: false,
//
//                         multiRowsDisplay:true,
//                         showStrikeThrough:false,
//                         showUnderLineButton: false,
//                         showClearFormat: false,
//                         showFontSize: true,
//                       ),
//                       controller: widget.controller!,
//                     ),),
//                     Expanded(
//                       child: Padding(
//                         padding: EdgeInsets.all(0.5 * edge),
//                         child: QuillEditor.basic(
//                           controller: widget.controller!,
//
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
