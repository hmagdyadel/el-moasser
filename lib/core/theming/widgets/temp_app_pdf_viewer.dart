import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' as tr;
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import '../../constants/dimensions_constants.dart';
import '../../helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class AppPdfViewer extends StatefulWidget {
  final String pdfUrl;
  final String title;
  final bool isRotated;
  final bool isRTL;


  const AppPdfViewer({
    super.key,
    required this.pdfUrl,
    required this.title,
    required this.isRotated,
    required this.isRTL,
  });

  @override
  State<AppPdfViewer> createState() => _AppPdfViewerState();
}

class _AppPdfViewerState extends State<AppPdfViewer> {
  // ignore: unused_field
  InAppWebViewController? _controller;
  bool _isLoading = true;

  String get htmlContent => '''
<!DOCTYPE html>
<html lang=${widget.isRTL?"ar":"en"}>
  <head>
    <meta charset="utf-8" />
    <title>${widget.title}</title>
    <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1"/>
    <script src="https://documentcloud.adobe.com/view-sdk/main.js"></script>
    <style>
      html, body {
        margin: 0;
        padding: 0;
        height: 100%;
        width: 100%;
        background-color: white;
        overflow: hidden;
      }
      #viewer-container {
        display: flex;
        justify-content: center;
        align-items: center;
        width: 100vw;
        height: 100vh;
      }
      #adobe-dc-view {
        width: 100vw;
        height: 100vh;
        touch-action: manipulation;
        pointer-events: auto;
      }
    </style>
  </head>
  <body>
    <div id="viewer-container">
      <div id="adobe-dc-view"></div>
    </div>
    <script>
      document.addEventListener("adobe_dc_view_sdk.ready", () => {
        const view = new AdobeDC.View({
          clientId: "cc84bf55471c45da882dd7929829eb23",
          divId: "adobe-dc-view"
        });

        const config = {
          embedMode: "FULL_WINDOW",
          showAnnotationTools: false,
          showDownloadPDF: false,
          showPrintPDF: false,
          showLeftHandPanel: false,
          showFullScreen: false,
          dockPageControls: false,
          showPageControls: false,
          enableFormFilling: false, 
          enableSearchAPIs: false, 
          showZoomControl: false, 
          enableLinearization: false, 
          showToolBar: false, 
          showPrintPDFInToolbar: false, 
          enableMeasurementTools: false,
          enableFileAnnotations: false,
          enableAnnotationAPIs: false,
          enablePDFAnalytics: false,
        };

        view.previewFile({
          content: { location: { url: "${widget.pdfUrl}" } },
          metaData: { fileName: "${widget.title}" }
        }, config );
      });
    </script>
  </body>
</html>
''';

  @override
  void initState() {
    super.initState();
    debugPrint('pdfUrl: ${widget.pdfUrl}');
    if(widget.isRotated) {
      SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    }

  }
  @override
  void dispose() {
    if(widget.isRotated) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    }
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Directionality(
        textDirection: widget.isRTL?TextDirection.rtl:.ltr,
      child:
      PopScope(
        canPop: false,
      onPopInvokedWithResult: (didPop, t) {
        if (didPop) return; // already popped, do nothing
        context.pop(true);
      },
      child: Scaffold(
        backgroundColor: whiteColor,
        appBar: AppBar(
          backgroundColor: whiteColor,
          leadingWidth: width.w > 700 ? 150 : 70,
          elevation: 0,
          leading:Row(
            children: [
              SizedBox(width: edge),
              PressScale(
                onTap: () => context.pop(true),
                child: Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: blue50,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.arrow_back_ios_new_outlined,
                    color: mainBlueColor,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
          title: Text(
            widget.title,
            style: const TextStyle(
              color: blackColor,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          centerTitle: true,
        ),
        body: Stack(
          children: [
            InAppWebView(
              // The Adobe View SDK is fetched from a CDN and checks the
              // embedding origin. A baseUrl gives the document a real https
              // origin instead of about:blank, which loadHtmlString produced.
              initialData: InAppWebViewInitialData(
                data: htmlContent,
                baseUrl: WebUri('https://documentcloud.adobe.com'),
                mimeType: 'text/html',
                encoding: 'utf-8',
              ),
              initialSettings: InAppWebViewSettings(
                javaScriptEnabled: true,
                transparentBackground: false,
                supportZoom: true,
              ),
              onWebViewCreated: (controller) => _controller = controller,
              onLoadStop: (controller, url) {
                if (mounted) setState(() => _isLoading = false);
              },
              onReceivedError: (controller, request, error) {
                debugPrint('WebView error: ${error.description}');
              },
            ),
            if (_isLoading)
               Center(
                child: CircularProgressIndicator(
                  color: mainBlueColor,
                ),
              ),
          ],
        ),
      ),
    ));
  }
}
