import 'dart:convert';
import 'dart:developer' as developer;

import 'package:easy_localization/easy_localization.dart' as tr;
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/loader.dart';
import 'package:el_moasser_app/features/lesson_contents/data/models/lesson_contents_response.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'dart:collection';
import 'dart:developer' as dev;

import '../../core/theming/widgets/x_button.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

// ─── Screen ──────────────────────────────────────────────────────────────────

class Viewer2DGames extends StatefulWidget {
  const Viewer2DGames({super.key, required this.lo, required this.isRotated,});
  final   LearningObjectModel lo;
  final bool isRotated;
  //final bool isRTL;

  @override
  State<Viewer2DGames> createState() => _Canvas2DWebViewScreenState();
}

class _Canvas2DWebViewScreenState extends State<Viewer2DGames> {
  // ── Controllers ──
  InAppWebViewController? _webViewController;

  /// Resolved once in initState so build() stays cheap and the URL cannot
  /// change identity between rebuilds.
  Uri? _initialUri;

  // ── State ──
  double _loadProgress = 0;
  bool _isLoading = true;
  bool _hasError = false;
  String _errorMessage = '';
  int _userPoints = 0;
  //int    _fpsEstimate  = 0;

  /// Must match the global the SCORM page calls: its scorm-handler.js does
  /// `Api.postMessage(JSON.stringify(...))` and silently gives up when the
  /// object is missing, so a different name here means no messages at all.
  static const _jsChannel = 'Api';

  // ── Init ─────────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _handleRotate();
    _enableFullscreen();
    _initWebView();
  }

  /// Hands the whole screen to the game: no status bar, no navigation bar.
  /// Sticky so a stray swipe only reveals the bars briefly instead of
  /// resizing the WebView mid-play.
  void _enableFullscreen() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  void _handleRotate() {
    if (widget.isRotated) {
      SystemChrome.setPreferredOrientations([DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight]);
    }
  }

  void _initWebView() {
    // Guard against a missing content URL. Some entry points (e.g. the chatbot's
    // deeplink payload) may deliver a learning object without a mediaFile; in
    // that case show the error overlay instead of crashing the whole route with
    // a null-check exception inside initState.
    final mediaFile = widget.lo.mediaFile;
    if (mediaFile == null || mediaFile.isEmpty) {
      _hasError = true;
      _isLoading = false;
      _errorMessage = 'content_url_missing'.tr();
      return;
    }

    //  final uri=Uri.parse("https://storage.gps.com.eg/content_stg/templates/11/index.html").replace(
    final uri = Uri.parse(mediaFile).replace(
      queryParameters: {
        'id': widget.lo.referenceId.toString(),
        //'id':'2789',
        'token': "app_${UserUtilities().serverTokenWithoutBearer}",
      },
    );
    dev.log("URI is ${uri.toString()}");
    _initialUri = uri;
  }

  /// Scripts that must be in place before any page script runs.
  ///
  /// The `Api` shim lives here rather than in a load callback: the SCORM
  /// content posts with `Api.postMessage(...)`, the API webview_flutter's
  /// addJavaScriptChannel installed. InAppWebView exposes
  /// `flutter_inappwebview.callHandler` instead, so without this every score
  /// report would silently vanish.
  UnmodifiableListView<UserScript> get _initialScripts =>
      UnmodifiableListView<UserScript>([
        UserScript(
          source: '''
            window.$_jsChannel = {
              postMessage: function(message) {
                window.flutter_inappwebview.callHandler('$_jsChannel', message);
              }
            };
          ''',
          injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START,
        ),
      ]);

  // ── JS injection ─────────────────────────────────────────────────────────

  Future<void> _injectPerformanceJS() async {
    final js = '''
(function() {
  if (window.__flutterPerfReady) return;
  window.__flutterPerfReady = true;

  // 1. GPU-composite all canvas & animated elements
  const s = document.createElement('style');
  s.textContent = `
    canvas {
      will-change: transform, opacity;
      transform: translateZ(0);
      backface-visibility: hidden;
    }
  `;
  document.head?.appendChild(s);

  // 2. Throttle runaway setInterval polling to at most ~60 Hz.
  //  Only raises delays that are effectively "as fast as possible" (0 or
  //  unset). A real delay is left exactly as given: CreateJS's TIMEOUT timing
  //  mode below schedules its ticks through setTimeout/setInterval at
  //  1000/framerate, and rounding those would reintroduce the uneven cadence
  //  this injection exists to remove.
  const _orig = window.setInterval.bind(window);
  window.setInterval = (fn, delay, ...a) =>
    _orig(fn, (delay == null || delay < 16) ? 16 : delay, ...a);

  // 3. Even out the tick cadence.
  //  The content sets `createjs.Ticker.framerate = 30` but never sets
  //  timingMode, so CreateJS 1.0 defaults to RAF_SYNCHED: it runs on rAF and
  //  DROPS frames to approximate 30 fps. Against a 60 Hz panel that is a 2:1
  //  decimation; against 90/120 Hz the ratio is not an integer and the beat
  //  drifts, which reads as the animation jumping between frames.
  //
  //  TIMEOUT mode drives the tick from setTimeout at a true 1000/framerate
  //  interval, so each frame is shown for an equal slice of time. It is not
  //  vsync-aligned, but an even cadence beats a synced-but-decimated one for
  //  this kind of flat 30 fps vector content.
  //
  //  NOTE: deliberately no requestAnimationFrame wrapper here. Wrapping rAF
  //  adds a second scheduling hop on top of CreateJS's own frame dropping,
  //  and two independent decimators on one loop produce exactly the uneven
  //  cadence this is meant to remove. Pausing goes through Ticker instead.
  (function() {
    function tuneTicker() {
      if (!window.createjs || !createjs.Ticker) return false;
      try {
        if (createjs.Ticker.timingMode !== undefined &&
            createjs.Ticker.TIMEOUT !== undefined) {
          createjs.Ticker.timingMode = createjs.Ticker.TIMEOUT;
        }
      } catch (e) { return false; }
      return true;
    }
    // createjs loads from a CDN and the content configures the Ticker only
    // after its manifest finishes, so retry briefly rather than assume it is
    // already there.
    if (!tuneTicker()) {
      var tries = 0;
      var iv = setInterval(function() {
        if (tuneTicker() || ++tries > 40) clearInterval(iv);
      }, 250);
    }
  })();

  // 4. Pause / resume via CreateJS's own switch, which halts the tick chain
  //    outright instead of spinning a wrapped rAF for nothing.
  window.__flutterPause = function() {
    try { if (window.createjs) createjs.Ticker.paused = true; } catch (e) {}
  };
  window.__flutterResume = function() {
    try { if (window.createjs) createjs.Ticker.paused = false; } catch (e) {}
  };

  // 5. Debounce the content's resize handler.
  //  These pages poll innerWidth/innerHeight every 300 ms and call
  //  resizeCanvas() on any change, which REALLOCATES the whole multi-megapixel
  //  backing store. While the system bars or keyboard animate, the dimensions
  //  change on every poll, producing a burst of reallocations that shows up as
  //  visible glitching. Coalesce them into one resize once motion settles.
  (function() {
    function wrap() {
      var orig = window._animResize;
      if (typeof orig !== 'function' || orig.__flutterDebounced) return false;
      var t = null;
      var debounced = function() {
        clearTimeout(t);
        t = setTimeout(function() { try { orig(); } catch (e) {} }, 150);
      };
      debounced.__flutterDebounced = true;
      try { window.removeEventListener('resize', orig); } catch (e) {}
      window._animResize = debounced;
      window.addEventListener('resize', debounced);
      return true;
    }
    // The handler is installed by the page only once `stage` exists, which may
    // be after this injection runs — retry briefly, then give up.
    if (wrap()) return;
    var tries = 0;
    var iv = setInterval(function() {
      if (wrap() || ++tries > 40) clearInterval(iv);
    }, 250);
  })();
})();
''';
    try {
      await _webViewController?.evaluateJavascript(source: js);
    } catch (e) {
      developer.log('JS injection failed: $e');
    }
  }

  // ── JS → Flutter messages ─────────────────────────────────────────────────

  /// Receives messages posted from the WebView's JavaScript via
  /// `Api.postMessage(...)`. The page sends JSON, e.g.
  /// `Api.postMessage(JSON.stringify({type:"point", value:10}))`.
  void _onJsMessage(String message) {
    developer.log('_onJsMessage $message');

    try {
      final data = jsonDecode(message) as Map<String, dynamic>;
      developer.log('iam getting data $data');
      final type = data['type'] as String?;

      switch (type) {
        case 'point':
          final value = (data['value'] as num?)?.toInt() ?? 0;
          if (mounted) {
            setState(() => _userPoints = value);
          }
          developer.log('User points updated: $_userPoints');
          break;
        default:
          developer.log('Unhandled JS message type: $type');
      }
    } catch (e) {
      developer.log('Failed to parse JS message: $message ($e)');
    }
  }

  // ── Controls ─────────────────────────────────────────────────────────────

  Future<void> _reload() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
      _loadProgress = 0;
    });
    await _webViewController?.reload();
  }

  // ── Lifecycle ─────────────────────────────────────────────────────────────

  @override
  void dispose() {
    // The native WebView (Android WebView / WKWebView) is NOT freed when the
    // Dart controller is collected, so every game opened used to leave its
    // renderer, GL surface and JS heap alive for the rest of the session and
    // the OS eventually killed the app. Tear it down explicitly: drop the JS
    // channel and delegate so no callback can fire into a dead State, then
    // navigate to a blank page so the renderer releases the game's memory.
    _teardownWebView();

    // Restore the system bars here rather than only in backToNormalDirection():
    // that runs on the back gesture, so any other way off this screen would
    // otherwise leave the rest of the app without a status bar.
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    super.dispose();

  }

  /// Best-effort native WebView teardown.
  ///
  /// InAppWebView disposes its own native view with the widget, so the channel
  /// and delegate teardown the previous implementation needed is now handled
  /// for us. Navigating to about:blank is kept deliberately: it makes the
  /// renderer drop the game's JS heap and GL surface immediately rather than
  /// whenever the platform gets around to reclaiming the view, which is what
  /// the original memory-leak fix was about. Guarded because the
  /// missing-mediaFile path never creates a controller at all.
  void _teardownWebView() {
    try {
      _webViewController?.stopLoading();
    } catch (_) {}
    try {
      _webViewController?.loadUrl(
        urlRequest: URLRequest(url: WebUri('about:blank')),
      );
    } catch (_) {}
    _webViewController = null;
  }
  void backToNormalDirection(){
    if (widget.isRotated) {
      SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
    }
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {

    return Directionality(
        textDirection: widget.lo.lang=='ar'?TextDirection.rtl:.ltr,
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, t) async {

            if (didPop) return; // already popped, do nothing

            if (context.mounted) {
              backToNormalDirection();
              context.pop(true);
            }
          },
          child: Scaffold(
            backgroundColor: blackColor,
            // No SafeArea and no app bar: the game owns the full surface,
            // including the areas the status and navigation bars used to hold.
            body: _buildWebViewStack(),
          ),
        )
    );
  }

  // ── App bar ───────────────────────────────────────────────────────────────

  /* Widget _buildAppBar() {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 8,
        left: 16,
        right: 16,
        bottom: 12,
      ),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        border: Border(
          bottom: BorderSide(
            color: secBlueColor.withValues(alpha: 0.2),
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: secBlueColor.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Back button
          PressScale(
            onTap: () => Navigator.of(context).maybePop(),
            child: const Icon(Icons.arrow_back_ios_new,
                color: blue300, size: 18),
          ),
          const SizedBox(width: 12),

          // Animated accent dot
          AnimatedBuilder(
            animation: _pulseAnim,
            builder: (_, __) => Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: secBlueColor,
                boxShadow: [
                  BoxShadow(
                    color: secBlueColorGlow,
                    blurRadius: 10 * _pulseAnim.value,
                    spreadRadius: 2 * _pulseAnim.value,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),

          // Title
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.lo.name??'',
                  style: const TextStyle(
                    fontSize: 11,
                    letterSpacing: 2.5,
                    fontWeight: FontWeight.w700,
                    color: secBlueColor,
                  ),
                ),
                Text(
                  widget.lo.mediaFile??urlTestFor2d,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    color: blue300,
                  ),
                ),
              ],
            ),
          ),

          // FPS badge
          _FpsBadge(fps: _fpsEstimate),
        ],
      ),
    );
  }*/

  // ── WebView stack ─────────────────────────────────────────────────────────

  Widget _buildWebViewStack() {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Null only on the missing-mediaFile path, where the error overlay
        // below is what the user sees.
        if (_initialUri != null)
          InAppWebView(
            initialUrlRequest: URLRequest(url: WebUri.uri(_initialUri!)),
            initialUserScripts: _initialScripts,
            initialSettings: InAppWebViewSettings(
              javaScriptEnabled: true,
              transparentBackground: false,
              supportZoom: false,
              // The CreateJS soundtrack must be able to start without a tap,
              // which never arrives inside an embedded WebView.
              mediaPlaybackRequiresUserGesture: false,
              allowsInlineMediaPlayback: true,
              isInspectable: kDebugMode,
            ),
            onWebViewCreated: (controller) {
              _webViewController = controller;
              controller.addJavaScriptHandler(
                handlerName: _jsChannel,
                callback: (args) {
                  if (args.isNotEmpty) _onJsMessage(args.first.toString());
                  return null;
                },
              );
            },
            onProgressChanged: (controller, p) {
              if (mounted) setState(() => _loadProgress = p / 100.0);
            },
            onLoadStart: (controller, url) {
              if (mounted) {
                setState(() {
                  _isLoading = true;
                  _hasError = false;
                });
              }
            },
            onLoadStop: (controller, url) async {
              await _injectPerformanceJS();
              if (mounted) setState(() => _isLoading = false);
            },
            onReceivedError: (controller, request, error) {
              if (!(request.isForMainFrame ?? false)) {
                developer.log('Ignored subresource error: ${error.description}');
                return;
              }
              developer.log('WebView error: ${error.description}');
              if (mounted) {
                setState(() {
                  _hasError = true;
                  _isLoading = false;
                  _errorMessage = error.description;
                });
              }
            },
            shouldOverrideUrlLoading: (controller, action) async =>
                action.isForMainFrame
                    ? NavigationActionPolicy.ALLOW
                    : NavigationActionPolicy.CANCEL,
          ),

        // Thin progress bar
        if (_isLoading && _loadProgress > 0 && _loadProgress < 1)
          Positioned(top: 0, left: 0, right: 0, child: _GlowProgressBar(value: _loadProgress)),

        // Loading overlay
        if (_isLoading)
          _buildLoadingOverlay(),

        // Error overlay
        if (_hasError)
          _buildErrorOverlay(),
        // Keeps clear of a notch or camera cutout: in immersive mode the
        // status bar no longer reserves that space, but viewPadding still
        // reports it.
        Positioned(
          top: MediaQuery.of(context).viewPadding.top + edge * 0.75,
          // right: widget.lo.lang == 'ar'
          //     ? (MediaQuery.of(context).viewPadding.right/2)  + edge * 1.5
          //     : null,
          right: (MediaQuery.of(context).viewPadding.right/2)  + edge * 1.5,
          // left: widget.lo.lang == 'ar'
          //     ? null
          //     : (MediaQuery.of(context).viewPadding.left/2)  + edge * 1.5,
          child: XButton(
            size: 40,
            onTap: () {
              backToNormalDirection();
              Navigator.of(context).pop(true);
            },
          ),
        ),
      ],
    );
  }

  // ── Loading overlay ───────────────────────────────────────────────────────

  Widget _buildLoadingOverlay() {
    return Container(
      color: blackColor.withValues(alpha: 0.93),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Loader(color: mainBlueColor),
            const SizedBox(height: 20),
            Text('loading'.tr(), style: TextStyle(color: blue300, fontSize: 13, letterSpacing: 1.2)),
            const SizedBox(height: 6),
            _PulsingPercent(progress: _loadProgress, color: secBlueColor),
          ],
        ),
      ),
    );
  }

  // ── Error overlay ─────────────────────────────────────────────────────────

  Widget _buildErrorOverlay() {
    return Container(
      color: blackColor.withValues(alpha: 0.95),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.wifi_off_rounded, size: 44, color: blue300),
              const SizedBox(height: 16),
              const Text(
                'Failed to load',
                style: TextStyle(color: blue100, fontSize: 17, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(
                _errorMessage,
                textAlign: TextAlign.center,
                style: const TextStyle(color: blue300, fontSize: 12),
              ),
              const SizedBox(height: 24),
              _GlowButton(label: 'retry'.tr(), icon: Icons.refresh, onTap: _reload),
            ],
          ),
        ),
      ),
    );
  }

  // ── Control bar ───────────────────────────────────────────────────────────

  /*Widget _buildControlBar() {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).padding.bottom + 8,
        top: 10,
        left: 24,
        right: 24,
      ),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        border: Border(
          top: BorderSide(
            color: secBlueColor.withValues(alpha: 0.12),
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Back
          _ControlBtn(
            icon: Icons.arrow_back_ios_new,
            label: 'Back',
            onTap: () => _webViewController.goBack(),
          ),

          // Reload
          _ControlBtn(
            icon: Icons.refresh_rounded,
            label: 'Reload',
            onTap: _reload,
          ),


        ],
      ),
    );
  }*/
}

// ─── Reusable small widgets ───────────────────────────────────────────────────


class _PulsingPercent extends StatefulWidget {
  final double progress;
  final Color color;
  const _PulsingPercent({required this.progress, required this.color});

  @override
  State<_PulsingPercent> createState() => _PulsingPercentState();
}

class _PulsingPercentState extends State<_PulsingPercent> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  )..repeat(reverse: true);

  late final Animation<double> _anim =
      Tween<double>(begin: 0.6, end: 1.0).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, _) => Text(
        '${(widget.progress * 100).round()}%',
        style: TextStyle(
          color: widget.color.withValues(alpha: _anim.value),
          fontSize: 20,
          fontWeight: FontWeight.w800,
          letterSpacing: 2,
        ),
      ),
    );
  }
}

class _GlowButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  const _GlowButton({required this.label, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
        decoration: BoxDecoration(
          color: secBlueColor.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: secBlueColor, width: 1.5),
          boxShadow: [BoxShadow(color: secBlueColor, blurRadius: 16)],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: secBlueColor, size: 18),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(color: secBlueColor, fontWeight: FontWeight.w700, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlowProgressBar extends StatelessWidget {
  final double value;
  const _GlowProgressBar({required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 3,
      decoration: BoxDecoration(boxShadow: [BoxShadow(color: secBlueColor, blurRadius: 6)]),
      child: LinearProgressIndicator(value: value, backgroundColor: Colors.transparent, valueColor: AlwaysStoppedAnimation<Color>(secBlueColor), minHeight: 3),
    );
  }
}


