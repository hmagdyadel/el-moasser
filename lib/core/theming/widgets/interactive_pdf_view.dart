// import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import '../../../features/video_player/data/models/viewer_arguments.dart';
// import '../../../features/lesson_contents/ui/widgets/viewer_appbar.dart';
// import '../../constants/dimensions_constants.dart';
//
// class InteractivePdfView extends StatefulWidget {
//   const InteractivePdfView({super.key, required this.arguments});
//
//   final ViewerArguments arguments;
//
//   @override
//   State<InteractivePdfView> createState() => _InteractivePdfViewState();
// }
//
// class _InteractivePdfViewState extends State<InteractivePdfView> {
//   late final WebViewController _controller;
//
//   String get htmlContent => '''
// <!DOCTYPE html>
// <html lang="en">
//   <head>
//     <meta charset="utf-8" />
//     <title>Interactive PDF Viewer</title>
//     <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1"/>
//     <script src="https://documentcloud.adobe.com/view-sdk/main.js"></script>
//     <style>
//       html, body {
//         margin: 0;
//         padding: 0;
//         height: 100%;
//         width: 100%;
//         background-color: white;
//         overflow: hidden;
//       }
//       #viewer-container {
//         display: flex;
//         justify-content: center;
//         align-items: center;
//         width: 100vw;
//         height: 100vh;
//       }
//       #adobe-dc-view {
//         width: 100vw;
//         height: 100vh;
//         touch-action: manipulation;
//         pointer-events: auto;
//       }
//       iframe{
//             margin-left:  -30px !important;
//         }
//     </style>
//   </head>
//   <body>
//     <div id="viewer-container">
//       <div id="adobe-dc-view"></div>
//     </div>
//     <script>
//       document.addEventListener("adobe_dc_view_sdk.ready", () => {
//         const view = new AdobeDC.View({
//           clientId: "cc84bf55471c45da882dd7929829eb23",
//           divId: "adobe-dc-view"
//         });
//
//         const config = {
//           embedMode: "FULL_WINDOW",
//           showAnnotationTools: false,
//           showDownloadPDF: false,
//           showPrintPDF: false,
//           showLeftHandPanel: false,
//           showFullScreen: false,
//           dockPageControls: false,
//           dockPageControls: false,
//           showPageControls: false,
//           showLeftHandPanel: false,
//           enableFormFilling: false,
//           enableSearchAPIs: false,
//           showZoomControl: false,
//           enableLinearization: false,
//           showToolBar: false,
//           showPrintPDFInToolbar: false,
//           enableMeasurementTools: false,
//           enableFileAnnotations: false,
//           enableAnnotationAPIs: false,
//           enablePDFAnalytics: false,
//         };
//
//         view.previewFile({
//           content: { location: { url: "${widget.arguments.url}" } },
//           metaData: { fileName: "${widget.arguments.title}" }
//         }, config );
//
//         // Hide Adobe top bar
//         const cleanupAdobeUI = () => {
//           const header = document.querySelector(".sdk-HeaderView-header");
//           if (header) header.style.display = "none";
//           else setTimeout(cleanupAdobeUI, 300);
//         };
//         cleanupAdobeUI();
//       });
//     </script>
//   </body>
// </html>
// ''';
//
//
//   @override
//   void initState() {
//     super.initState();
//
//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setBackgroundColor(Colors.white)
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onPageFinished: (_) => _fixAdobeOverlay(),
//           onWebResourceError: (error) {
//             debugPrint('WebView error: \$error');
//           },
//         ),
//       )
//       ..loadHtmlString(htmlContent);
//   }
//
//   /// Fixes Adobe overlay issue where a transparent div blocks taps
//   Future<void> _fixAdobeOverlay() async {
//     debugPrint("Calling _fixAdobeOverlay");
//     await _controller.runJavaScript('''
//       const removeOverlay = () => {
//         const overlays = document.querySelectorAll('div[style*="z-index"]');
//         overlays.forEach(o => {
//           const z = parseInt(window.getComputedStyle(o).zIndex || '0');
//           if (z > 1000) o.style.pointerEvents = 'none';
//         });
//         setTimeout(removeOverlay, 1000);
//       };
//       removeOverlay();
//     ''');
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: whiteColor,
//       body: Stack(
//         children: [
//           WebViewWidget(controller: _controller),
//           Align(
//             alignment: Alignment.topCenter,
//             child: Container(
//               width: width.w,
//               height: 100.h,
//               color: Colors.white,
//               child: viewerAppBar(context, widget.arguments),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
