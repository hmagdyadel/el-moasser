import 'dart:collection';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import '../../../features/lesson_contents/data/models/lesson_contents_response.dart';
import '../../constants/dimensions_constants.dart';
import '../../helpers/extensions.dart';
import 'x_button.dart';

class TempAppUrlViewer extends StatefulWidget {
  const TempAppUrlViewer({super.key, required this.los,});

  final LearningObjectModel los;

  @override
  State<TempAppUrlViewer> createState() => _TempAppUrlViewerState();
}

class _TempAppUrlViewerState extends State<TempAppUrlViewer> {
  // Held for imperative calls (reload, evaluateJavascript) even though the
  // current screen only needs the declarative callbacks.
  // ignore: unused_field
  InAppWebViewController? _controller;
  bool _isLoading = false;

  /// Bridges the channel name the hosted content already calls.
  ///
  /// GPS activities post with `GPSChannel.postMessage(...)` — the API
  /// webview_flutter's addJavaScriptChannel installed. InAppWebView instead
  /// exposes `flutter_inappwebview.callHandler`, so without this shim every
  /// message (including 'close') would silently vanish. Injected at document
  /// start so it exists before any page script runs.
  static final UnmodifiableListView<UserScript> _channelShim =
      UnmodifiableListView<UserScript>([
    UserScript(
      source: '''
        window.GPSChannel = {
          postMessage: function(message) {
            window.flutter_inappwebview.callHandler('GPSChannel', message);
          }
        };
      ''',
      injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START,
    ),
  ]);

  @override
  void initState() {
    super.initState();
    handleOrientation();

    _requestPermissions();
  }

  void handleOrientation() {
    if (widget.los.orientation == 1) {
      SystemChrome.setPreferredOrientations([DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight]);
    }
  }

  Future<void> _requestPermissions() async {
    await [Permission.camera, Permission.microphone].request();
  }

  @override
  void dispose() {
    super.dispose();
    if (widget.los.orientation == 1) {
      SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
        textDirection:widget.los.lang=='ar'? TextDirection.rtl:.ltr,
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, t) {
            if (didPop) return; // already popped, do nothing
            context.pop(true);
          },
          child: Scaffold(
            // Extend body behind app bar if we had one, but we'll use a SafeArea column
            body: Stack(
              children: [
                InAppWebView(
                  initialUrlRequest:
                      URLRequest(url: WebUri(widget.los.mediaFile!.trim())),
                  initialUserScripts: _channelShim,
                  initialSettings: InAppWebViewSettings(
                    javaScriptEnabled: true,
                    transparentBackground: true,
                    userAgent:
                        "Mozilla/5.0 (Linux; Android 13; Mobile) AppleWebKit/537.36 (HTML, like Gecko) Chrome/114.0.5735.196 Mobile Safari/537.36",
                    // Was setMediaPlaybackRequiresUserGesture(false) on Android.
                    mediaPlaybackRequiresUserGesture: false,
                    allowsInlineMediaPlayback: true,
                    isInspectable: kDebugMode,
                  ),
                  onWebViewCreated: (controller) {
                    _controller = controller;
                    controller.addJavaScriptHandler(
                      handlerName: 'GPSChannel',
                      callback: (args) {
                        if (args.isNotEmpty && mounted) {
                          parsingWebMessage(args.first.toString(), context);
                        }
                        return null;
                      },
                    );
                  },
                  onPermissionRequest: (controller, request) async =>
                      PermissionResponse(
                    resources: request.resources,
                    action: PermissionResponseAction.GRANT,
                  ),
                  onLoadStart: (controller, url) {
                    if (mounted) setState(() => _isLoading = true);
                  },
                  onLoadStop: (controller, url) {
                    if (mounted) setState(() => _isLoading = false);
                  },
                  onReceivedError: (controller, request, error) {
                    // A failed image or font must not tear down the whole
                    // viewer with an error snackBar.
                    if (!(request.isForMainFrame ?? false)) return;
                    if (!mounted) return;
                    setState(() => _isLoading = false);
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Error: ${error.description}')));
                  },
                ),
                if (_isLoading) const Center(child: CircularProgressIndicator(color: Color(0xFF6C63FF))),
                // The page filling this screen is arbitrary web content, so nothing in
                // it can be relied on to close the viewer — only GPS-authored activities
                // post the 'close' message on GPSChannel. Without this button an ad that
                // opens here (and forces landscape) leaves no way back into the app.
                Positioned(
                  top: MediaQuery.of(context).viewPadding.top + edge * 0.9,
                  right: widget.los.lang =='ar'
                      ? (MediaQuery.of(context).viewPadding.right/2) + edge * 1.5
                      : null,
                  left: widget.los.lang =='ar'
                      ? null
                      : (MediaQuery.of(context).viewPadding.left/2)  + edge * 1.5,
                  child: XButton(
                    onTap: () {
                      if (mounted) {
                        context.pop(true);
                      }
                    },
                  ),

                ),
                SafeArea(
                  child: Padding(
                    padding: EdgeInsets.all(edge * 0.5),
                    child: Align(
                      alignment: AlignmentDirectional.topStart,
                      child: XButton(onTap: () => context.pop(true)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        )
    );
  }

  void parsingWebMessage(String message, BuildContext context) {
    debugPrint("Message from WebView: $message");
    final Map<String, dynamic> data = jsonDecode(message);

    final String type = data['type'];
    final dynamic content = data['content'];

    switch (type) {
      case 'close':
        context.pop(true);
        break;

      case 'successMessage':
        context.showSuccessToast(content.toString());
        break;

      case 'errorMessage':
        context.showErrorToast(content.toString());
        break;
      case 'alertMessage':
        context.showAlertToast(content.toString());
        break;



      default:
        debugPrint("Unknown type: $type");
    }
  }
}
