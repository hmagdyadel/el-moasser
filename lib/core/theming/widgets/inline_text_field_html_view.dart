// import 'package:el_moasser_app/features/questions/data/models/questions/user_question_model.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_math_fork/flutter_math.dart';
// import 'package:html/parser.dart' as html_parser;
// import 'package:html/dom.dart' as dom;
// class InlineTextFieldHtmlView extends StatefulWidget {
//   final String htmlText;
//   final CcUserQuestion question;
//
//
//   const InlineTextFieldHtmlView({super.key, required this.htmlText, required this.question});
//
//   @override
//   State<InlineTextFieldHtmlView> createState() => _InlineTextFieldHtmlViewState();
// }
//
// class _InlineTextFieldHtmlViewState extends State<InlineTextFieldHtmlView> {
//   final Map<int, TextEditingController> inputControllers = {};
//
//   @override
//   Widget build(BuildContext context) {
//     return RichText(
//       text: TextSpan(
//         style: TextStyle(color: Colors.black, fontSize: 16),
//         children: parseHtmlToInlineSpans(widget.htmlText, inputControllers),
//       ),
//     );
//   }
//
//   List<InlineSpan> parseHtmlToInlineSpans(String htmlText, Map<int, TextEditingController> controllers) {
//
//     final document = html_parser.parse(htmlText);
//     final List<InlineSpan> spans = [];
//
//     void walk(dom.Node node) {
//       if (node is dom.Text) {
//         final text = node.text.replaceAll('\u00A0', ' '); // clean &nbsp;
//
//         final regex = RegExp(r'##(\d+)##');
//         int last = 0;
//        // question.userAnswerList.clear();
//         for (final match in regex.allMatches(text)) {
//
//           if (match.start > last) {
//             spans.add(TextSpan(text: text.substring(last, match.start)));
//           }
//
//           final id = int.parse(match.group(1)!);
//
//           controllers.putIfAbsent(id, () => TextEditingController());
//
//           spans.add(
//             WidgetSpan(
//               alignment: PlaceholderAlignment.middle,
//               child: SizedBox(
//                 width: 100,
//                 child: TextField(
//                   controller: controllers[id],
//                   onChanged: (value){
//                     try {
//                     //  print(widget.question.userAnswerList.length);
//                       widget.question.userAnswerList[id] = value;
//                     } catch (e, s) {
//                       debugPrint(s.toString());
//                     }
//                   },
//                   decoration: const InputDecoration(
//                     isDense: true,
//                     contentPadding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                     border: OutlineInputBorder(),
//                   ),
//                 ),
//               ),
//             ),
//           );
//
//           last = match.end;
//         }
//
//         if (last < text.length) {
//           spans.add(TextSpan(text: text.substring(last)));
//         }
//       } else if (node is dom.Element) {
//         // Handle LaTeX
//         if (node.classes.contains('math')) {
//           final latex = node.text.trim();
//
//           spans.add(
//             WidgetSpan(
//               alignment: PlaceholderAlignment.middle,
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 4),
//                 child: Math.tex(
//                   latex,
//                   textStyle: const TextStyle(fontSize: 16),
//                 ),
//               ),
//             ),
//           );
//         } else {
//           for (final child in node.nodes) {
//             walk(child);
//           }
//         }
//       }
//     }
//
//
//     for (final node in document.body!.nodes) {
//       walk(node);
//     }
//
//     return spans;
//   }
// }