import 'dart:collection';
import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:math' as math;
import 'package:easy_localization/easy_localization.dart' as tr;
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/loader.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:flutter/services.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import '../../core/constants/dimensions_constants.dart';
import '../../core/theming/widgets/x_button.dart';
import '../lesson_contents/data/models/lesson_contents_response.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class Viewer3DGames extends StatefulWidget {
  final LearningObjectModel lo;
  final bool isRotated;
 // final bool isRTL;
  const Viewer3DGames({super.key, required this.lo, required this.isRotated,});

  @override
  State<Viewer3DGames> createState() => _ArVrWebViewScreenState();
}

class _ArVrWebViewScreenState extends State<Viewer3DGames> with WidgetsBindingObserver {
  // ── WebView ──
  InAppWebViewController? _wvc;
  bool _isWebViewInitialized = false;

  /// Content URL, resolved in _initWebView. Null means there was nothing to
  /// load and the error overlay is showing instead.
  Uri? _initialUri;

  // ── Camera / mic permission ──
  bool _permissionDenied = false;
  /// True while the user is away in the system Settings page, so that
  /// the next resume re-checks the permission instead of ignoring it.
  bool _awaitingSettingsReturn = false;

  // ── Loading state ──
  bool _isLoading = true;
  bool _hasError = false;
  String _errorMessage = '';
  double _loadProgress = 0;

  // ── Gyroscope ──
  StreamSubscription<GyroscopeEvent>? _gyroSub;
  StreamSubscription<AccelerometerEvent>? _accelSub;

  // Raw sensor values
  double _gx = 0, _gy = 0, _gz = 0; // rad/s
  double _ax = 0, _ay = 0, _az = 0; // m/s²

  // Integrated Euler angles (radians)
  double _alpha = 0; // Z — yaw
  double _beta = 0; // X — pitch
  double _gamma = 0; // Y — roll

  DateTime _lastGyroTime = DateTime.now();

  // Sensor status
  // bool _gyroAvailable   = false;
  // bool _gyroPermission  = false; // iOS only
  bool _gyroInjected = false;

  // Throttle: send JS at most every 33 ms (~30 fps)
  DateTime _lastJsSend = DateTime.now();

  /// True once dispose() has run. The sensor streams are cancelled there, but
  /// a callback already dispatched can still land afterwards, and it must not
  /// touch a controller that is being torn down.
  bool _disposed = false;

  /// Back-pressure for the gyro bridge: runJavaScript is an async platform
  /// channel call, and Unity keeps the WebView's JS thread busy. Firing one
  /// per sensor event queued them faster than they drained and the channel
  /// backlog grew without bound. Never keep more than one in flight.
  bool _jsInFlight = false;

  static const _jsChannel = 'Api';
  static const _consoleChannel = 'FlutterConsole';

  /// Recreates the two globals webview_flutter's addJavaScriptChannel used to
  /// install. The injected Unity bridge calls `window.Api.postMessage(...)` and
  /// `FlutterConsole.postMessage(...)` directly in several places, and it
  /// feature-detects them (`if (window.Api && window.Api.postMessage)`) before
  /// sending — so without these shims it would quietly queue every message
  /// forever instead of failing loudly. Injected at document start so they
  /// exist before Unity's loader runs.
  UnmodifiableListView<UserScript> get _channelShims =>
      UnmodifiableListView<UserScript>([
        UserScript(
          source: '''
            window.$_jsChannel = {
              postMessage: function(message) {
                window.flutter_inappwebview.callHandler('$_jsChannel', message);
              }
            };
            window.$_consoleChannel = {
              postMessage: function(message) {
                window.flutter_inappwebview.callHandler('$_consoleChannel', message);
              }
            };
          ''',
          injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START,
        ),
      ]);

  // ── Init ──────────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _handleRotate();
    _enableFullscreen();
    _initSensors();

    _requestPermissionsThenLoad();
  }


  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state != AppLifecycleState.resumed) return;
    if (!_permissionDenied && !_awaitingSettingsReturn) return;
    _awaitingSettingsReturn = false;
    _recheckPermissionAfterResume();
  }

  Future<void> _recheckPermissionAfterResume() async {
    final camOk = await Permission.camera.isGranted;
    if (!mounted || !camOk) return;

    developer.log('Camera permission granted after resume — restarting viewer');
    setState(() {
      _permissionDenied = false;
      _isLoading = true;
      _hasError = false;
      _loadProgress = 0;
      _gyroInjected = false;
    });

    // The WebView was never built (permission was denied up front), so build
    // it now. If it does exist, reload so the page re-runs getUserMedia with
    // the permission finally in place.
    if (_wvc == null) {
      await _initWebView();
    } else {
      await _reload();
    }
  }

  Future<void> _requestPermissionsThenLoad() async {
    final camStatus = await Permission.camera.status;
    final micStatus = await Permission.microphone.status;

    if (!camStatus.isGranted) await Permission.camera.request();
    if (!micStatus.isGranted) await Permission.microphone.request();

    final camOk = await Permission.camera.isGranted;
    final micOk = await Permission.microphone.isGranted;

    developer.log('Camera: $camOk  Microphone: $micOk');
    if (!mounted) return;

    // Camera is mandatory for the AR/VR page. Building the WebView without it
    // leaves the user staring at a black screen, so show an actionable prompt
    // instead and wait for them to grant it.
    if (!camOk) {
      setState(() {
        _permissionDenied = true;
        _isLoading = false;
      });
      return;
    }

    // Build the WebView only after we know the OS answer.
    _initWebView();
  }

  /// Send the user to the OS settings page and flag that the next resume
  /// must re-check the permission.
  Future<void> _openAppSettingsForCamera() async {
    _awaitingSettingsReturn = true;
    await openAppSettings();
  }

  void _enableFullscreen() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    // SystemChrome.setPreferredOrientations([
    //   DeviceOrientation.portraitUp,
    //   DeviceOrientation.landscapeLeft,
    //   DeviceOrientation.landscapeRight,
    // ]);
  }

  void _handleRotate() {
    if (widget.isRotated) {
      // Start in landscape, but allow all orientations so the user can
      // still rotate manually if they want.
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
    }
    else{
      SystemChrome.setPreferredOrientations([

        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
    }
  }

  // ── WebView ───────────────────────────────────────────────────────────────

  Future<void> _initWebView() async {
    // The backend returns a null mediaFile for some published 3D objects, and
    // there is nothing to load without one. Show the error overlay instead of
    // letting the null-check operator in loadRequest throw and leave the user
    // on a dead black screen.
    final mediaFile = widget.lo.mediaFile;
    if (mediaFile == null || mediaFile.trim().isEmpty) {
      developer.log('3D learning object ${widget.lo.id} has no mediaFile');
      if (mounted) {
        setState(() {
          _hasError = true;
          _isLoading = false;
          _errorMessage = 'no_content'.tr();
        });
      }
      return;
    }

    // Purge before the view mounts. The previous implementation cleared the
    // cache on the controller and only then called loadRequest; InAppWebView
    // starts loading as soon as the widget is built, so the purge has to
    // happen here or the first load would still be served from cache.
    try {
      await InAppWebViewController.clearAllCache();
    } catch (e) {
      developer.log('Cache clear failed: $e');
    }
    try {
      await WebStorageManager.instance().deleteAllData();
    } catch (e) {
      developer.log('Web storage clear failed: $e');
    }

    if (!mounted) return;
    setState(() {
      _initialUri = Uri.parse(mediaFile.trim());
      _isWebViewInitialized = true;
    });
  }


  Future<void> _injectEarlyBridge(InAppWebViewController wvc) async {
    const js = '''
(function() {
  if (window.__unityBridgeReady) return; // avoid double-injection
  window.__unityBridgeReady = true;
  // Also mark the message-bridge flag the gyro fallback checks, so it
  // does not register a duplicate 'message' listener later.
  window.__unityMessageBridgeReady = true;

  // ── Pipe console.log / warn / error → Flutter terminal ──────────
  (function() {
    var _log   = console.log.bind(console);
    var _warn  = console.warn.bind(console);
    var _error = console.error.bind(console);
    function fwd(level, args) {
      var text = '[' + level + '] ' + Array.from(args).map(function(a) {
        return (typeof a === 'object') ? JSON.stringify(a) : String(a);
      }).join(' ');
      try { FlutterConsole.postMessage(text); } catch(e) {}
      return text;
    }
    console.log   = function() { _log.apply(console, arguments);   fwd('LOG',   arguments); };
    console.warn  = function() { _warn.apply(console, arguments);  fwd('WARN',  arguments); };
    console.error = function() { _error.apply(console, arguments); fwd('ERROR', arguments); };
  })();

  // ── Message queue ────────────────────────────────────────────────
  //  `window.Api` (Flutter's JavaScriptChannel) may not exist yet when
  //  Unity fires its first messages. Buffer them and flush once ready.
  var __msgQueue = [];

  // Dedupe: the postMessage monkey-patch AND the message-event listener
  // can both fire for the same Unity call, producing a double-send.
  var __lastPayload = null;
  var __lastPayloadTime = 0;

  function __sendToFlutter(payload) {
    var now = Date.now();
    if (payload === __lastPayload && (now - __lastPayloadTime) < 200) {
      return; // duplicate from patch + event, ignore
    }
    __lastPayload = payload;
    __lastPayloadTime = now;
    try {
      if (window.Api && window.Api.postMessage) {
        window.Api.postMessage(payload);
        console.log('[UnityBridge] → Flutter: ' + payload);
      } else {
        __msgQueue.push(payload);
        console.log('[UnityBridge] Api not ready, queued: ' + payload);
      }
    } catch(e) {
      console.warn('[UnityBridge] send failed: ' + e);
    }
  }

  // ── Monkey-patch postMessage for SYNCHRONOUS capture ────────────
  //  This page is the top-level document, so Unity's
  //  `window.parent.postMessage(message, "*")` resolves to
  //  `window.postMessage(...)` — i.e. posting to itself. Some WebView
  //  engines do NOT redeliver a self-postMessage as a 'message' event,
  //  so the listener above would never fire. Wrapping postMessage lets
  //  us capture the payload synchronously at call time, no event needed.
  //  The original is still invoked so any other listeners work too.
  if (!window.__unityPostPatched) {
    window.__unityPostPatched = true;
    var _origPost = window.postMessage ? window.postMessage.bind(window) : null;
    window.postMessage = function(msg, targetOrigin, transfer) {
      try {
        if (typeof msg === 'string') {
          if (msg.indexOf('__flutter:') !== 0) {
            // Forward Unity's message synchronously.
            console.log('[UnityBridge] postMessage patched: ' + msg);
            __sendToFlutter(msg);
          }
        }
      } catch(e) {
        console.warn('[UnityBridge] patch forward failed: ' + e);
      }
      if (_origPost) {
        try { return _origPost(msg, targetOrigin, transfer); } catch(e) { return; }
      }
    };
  }

  // Direct call target — Unity jslib can call window.__flutterReceive(msg)
  // instead of window.parent.postMessage(msg, "*") for zero-timing risk.
  window.__flutterReceive = function(msg) {
    var payload = (typeof msg === 'string') ? msg : JSON.stringify(msg);
    console.log('[UnityBridge] __flutterReceive called: ' + payload);
    __sendToFlutter(payload);
  };

  // Flush the queue as soon as Api appears.
  //  Only needed until `Api` shows up; once the channel exists __sendToFlutter
  //  posts directly and nothing is ever queued again, so the timer stops
  //  rather than polling five times a second for the whole session.
  var __flushTimer = setInterval(function() {
    if (!(window.Api && window.Api.postMessage)) return;
    while (__msgQueue.length) {
      var p = __msgQueue.shift();
      try { window.Api.postMessage(p); } catch(e) {}
    }
    clearInterval(__flushTimer);
  }, 200);
  window.__stopUnityFlush = function() { clearInterval(__flushTimer); };

  // ── Bridge window.parent.postMessage → Flutter Api channel ──────
  //  Unity WebGL (built in an iframe or top frame) calls:
  //    window.parent.postMessage(message, "*")
  //  `window.parent` delivers to the IMMEDIATE parent frame. If Unity sits
  //  inside nested <iframe>s, the event fires on an intermediate frame's
  //  window, NOT here. So we install a listener on every same-origin frame
  //  that bubbles the payload up to this window → Flutter.

  function __onMessage(event) {
    var data = event.data;
    if (data === undefined || data === null) return;
    // Ignore our own messages (the _sendToUnity fallback uses __flutter: prefix)
    var payload = (typeof data === 'string') ? data : JSON.stringify(data);
    if (typeof payload === 'string' && payload.indexOf('__flutter:') === 0) return;
    var origin = event.origin ? ' from:' + event.origin : '';
    console.log('[UnityBridge] postMessage received' + origin + ' — ' + payload);
    __sendToFlutter(payload);
  }
  window.addEventListener('message', __onMessage);
  document.addEventListener('message', __onMessage);

  // Console forwarding for same-origin child frames, so Unity's own
  // console.log("Unity -> Flutter", ...) shows up in the Flutter console.
  function __forwardConsole(win) {
    if (!win || win === window || !win.console) return;
    var wc = win.console;
    function pipe(level, args) {
      try {
        var text = '[' + level + ':iframe] ' + Array.from(args).map(function(a) {
          if (typeof a === 'object') {
            try { return JSON.stringify(a); } catch(e) { return String(a); }
          }
          return String(a);
        }).join(' ');
        if (window.top && window.top.FlutterConsole && window.top.FlutterConsole.postMessage) {
          window.top.FlutterConsole.postMessage(text);
        } else if (window.top && window.top.__flutterReceive) {
          window.top.__flutterReceive('__console__:' + text);
        }
      } catch(e) {}
    }
    var l0 = wc.log.bind(wc), w0 = wc.warn.bind(wc), e0 = wc.error.bind(wc);
    wc.log   = function() { l0.apply(wc, arguments); pipe('LOG',   arguments); };
    wc.warn  = function() { w0.apply(wc, arguments); pipe('WARN',  arguments); };
    wc.error = function() { e0.apply(wc, arguments); pipe('ERROR', arguments); };
  }

  var __patchedFrames = 0;

  function __patchFrame(win) {
    if (!win) return;
    try {
      if (win.__unityFramePatched) return;
      win.__unityFramePatched = true;
      if (win !== window) {
        // Child frame: catch 'message' events fired on THIS frame's window
        // (e.g. Unity calling window.parent.postMessage from a deeper frame)
        // and bubble the payload up to the top window → Flutter.
        win.addEventListener('message', function(event) {
          var data = event.data;
          if (data === undefined || data === null) return;
          var payload = (typeof data === 'string') ? data : JSON.stringify(data);
          if (typeof payload === 'string' && payload.indexOf('__flutter:') === 0) return;
          console.log('[UnityBridge] frame message: ' + payload);
          try {
            if (window.top && window.top.__flutterReceive) {
              window.top.__flutterReceive(payload);
            } else if (win.parent && win.parent !== win) {
              win.parent.postMessage(payload, '*');
            }
          } catch(e) {}
        });
        __forwardConsole(win);
        __patchedFrames++;
      }
    } catch(e) {
      // Cross-origin frame — cannot patch (messages may be lost).
    }
  }

  function __walkFrames(win) {
    try {
      __patchFrame(win);
      var n = win.frames ? win.frames.length : 0;
      for (var i = 0; i < n; i++) {
        try { __walkFrames(win.frames[i]); } catch(e) {}
      }
    } catch(e) {}
  }

  // Initial sweep + periodic re-sweep (Unity creates iframes late, after
  // the page script that embeds them has run).
  //  The sweep stops once frames stop appearing: Unity creates all of its
  //  iframes within the first seconds, and an interval that walks the whole
  //  frame tree forever kept the page (and this State) busy for the entire
  //  session.
  __walkFrames(window);
  var __idleSweeps = 0;
  var __sweepTimer = setInterval(function() {
    var before = __patchedFrames;
    __walkFrames(window);
    if (__patchedFrames !== before) {
      __idleSweeps = 0;
      console.log('[UnityBridge] patched ' + (__patchedFrames - before) +
        ' new frame(s) — total ' + __patchedFrames + ' patched');
    } else if (++__idleSweeps > 15) {
      clearInterval(__sweepTimer);
      console.log('[UnityBridge] frame sweep settled — stopped');
    }
  }, 1000);
  window.__stopUnitySweep = function() { clearInterval(__sweepTimer); };

  console.log('[UnityBridge] Early bridge ready — ' + __patchedFrames +
    ' frame(s) patched; queue + direct __flutterReceive + message listeners');
})();
''';
    try {
      await wvc.evaluateJavascript(source: js);
    } catch (e) {
      debugPrint('[EarlyBridge] Injection failed: $e');
    }
  }

  Future<void> _injectGyroSupport(InAppWebViewController wvc) async {
    final js = '''
(function() {
  // ── 1. GPU perf hints for WebGL / canvas ──────────────────────────
  const st = document.createElement('style');
  st.textContent = `
    canvas, #ar-canvas, #vr-canvas, [class*="ar"], [class*="vr"] {
      will-change: transform, opacity;
      transform: translateZ(0);
      backface-visibility: hidden;
      image-rendering: pixelated;
    }
  `;
  document.head?.appendChild(st);

  // ── 2. iOS 13+ permission bootstrap ──────────────────────────────
  //  We try once silently. If the API exists and permission is needed,
  //  we attach a one-shot click listener to the document.
  if (typeof DeviceOrientationEvent !== 'undefined' &&
      typeof DeviceOrientationEvent.requestPermission === 'function') {

    // Try silently (will fail without gesture on iOS, that is OK)
    DeviceOrientationEvent.requestPermission()
      .then(state => {
        if (state === 'granted') {
          FlutterGyro.postMessage(JSON.stringify({ type:'permission', granted:true }));
        } else {
          // Attach one-shot gesture trigger
          const ask = async () => {
            document.removeEventListener('click', ask);
            document.removeEventListener('touchstart', ask);
            const r = await DeviceOrientationEvent.requestPermission();
            FlutterGyro.postMessage(JSON.stringify({
              type:'permission', granted: r === 'granted'
            }));
          };
          document.addEventListener('click',      ask, { once:true });
          document.addEventListener('touchstart', ask, { once:true });
        }
      })
      .catch(() => {});
  } else {
    // Android — permission not required
    FlutterGyro.postMessage(JSON.stringify({ type:'permission', granted:true }));
  }

  // ── 3. Synthetic event dispatcher ─────────────────────────────────
  //  Flutter will call window.__flutterGyro(alpha, beta, gamma,
  //    rotRate_alpha, rotRate_beta, rotRate_gamma,
  //    accel_x, accel_y, accel_z)
  //  Nine parameters, matching _sendGyroToJs exactly. This used to declare
  //  only six while the body read `alpha`/`beta`/`gamma` as globals, so every
  //  call threw a ReferenceError — 30+ exceptions a second, each with a stack.
  window.__flutterGyro = function(
    alpha, beta, gamma,
    ra, rb, rg,
    ax, ay, az
  ) {
    // DeviceOrientationEvent
    let oe;
    try {
      oe = new DeviceOrientationEvent('deviceorientation', {
        alpha:    alpha,
        beta:     beta,
        gamma:    gamma,
        absolute: true,
        bubbles:  true,
        cancelable: false,
      });
    } catch(e) {
      oe = document.createEvent('Event');
      oe.initEvent('deviceorientation', true, false);
      oe.alpha = alpha;
      oe.beta = beta;
      oe.gamma = gamma;
      oe.absolute = true;
    }
    window.dispatchEvent(oe);

    // DeviceMotionEvent
    let me;
    try {
      me = new DeviceMotionEvent('devicemotion', {
        acceleration: { x: ax, y: ay, z: az },
        accelerationIncludingGravity: { x: ax, y: ay, z: az },
        rotationRate: { alpha: ra, beta: rb, gamma: rg },
        interval: 16,
        bubbles: true,
        cancelable: false,
      });
    } catch(e) {
      me = document.createEvent('Event');
      me.initEvent('devicemotion', true, false);
      me.acceleration = { x: ax, y: ay, z: az };
      me.accelerationIncludingGravity = { x: ax, y: ay, z: az };
      me.rotationRate = { alpha: ra, beta: rb, gamma: rg };
      me.interval = 16;
    }
    window.dispatchEvent(me);
  };

  // ── 4. Patch A-Frame / Three.js / babylon.js sensor checks ────────
  //  Some frameworks test for sensor support before adding listeners.
  //  We make sure they see the API as available.
  if (typeof DeviceOrientationEvent === 'undefined') {
    window.DeviceOrientationEvent = function(){};
  }
  if (typeof DeviceMotionEvent === 'undefined') {
    window.DeviceMotionEvent = function(){};
  }

  console.log('[FlutterGyro] Gyroscope bridge ready');

  // ── 5. Message bridge ────────────────────────────────────────────
  //  The early bridge (_injectEarlyBridge) already registers the
  //  'message' listeners on window + document and exposes
  //  window.__flutterReceive. This fallback re-registers the window
  //  listener only in case the early bridge injection failed silently.
  if (!window.__unityMessageBridgeReady) {
    window.__unityMessageBridgeReady = true;
    window.addEventListener('message', function(event) {
      try {
        var payload = (typeof event.data === 'string')
          ? event.data
          : JSON.stringify(event.data);
        if (window.Api && window.Api.postMessage) {
          window.Api.postMessage(payload);
        }
      } catch(e) {
        console.warn('[UnityBridge] Failed to forward message:', e);
      }
    });
  }

  console.log('[UnityBridge] postMessage → Api channel bridge ready');
})();
''';

    try {
      await wvc.evaluateJavascript(source: js);
      if (mounted) setState(() => _gyroInjected = true);
    } catch (e) {
      developer.log('Gyro JS injection failed: $e');
    }
  }

  // ── Messages from JS ──────────────────────────────────────────────────────

  void _onJsMessage(String raw) {
    // debugPrint is visible in `flutter run` console (developer.log is not
    // shown by default unless the log filter is configured).
    debugPrint('[Unity→Flutter] $raw');

    // Console output forwarded from same-origin iframes (Unity's own logs).
    if (raw.startsWith('__console__:')) {
      debugPrint('[JS:iframe] ${raw.substring('__console__:'.length)}');
      return;
    }

    try {
      // ── Gyro / permission messages (internal) ──
      if (raw.contains('"permission"')) {
        final granted = raw.contains('"granted":true');
        if (granted) debugPrint('Gyro permission granted by page');
        return;
      }

      // ── Unity game messages ──
      // Unity sends plain strings or JSON, e.g.:
      //   "gameFinished"
      //   {"event":"score","value":100}
      _handleUnityMessage(raw);
    } catch (e) {
      debugPrint('[Unity→Flutter] Parse error: $e  raw=$raw');
    }
  }

  void _handleUnityMessage(String raw) {
    debugPrint('[UnityMessage] $raw');

    // Unity sends plain strings or JSON, e.g.:
    //   "gameFinished"
    //   {"event":"score","value":100}
    //   {"type":"levelComplete","level":3}

    // Try to parse as JSON first
    try {
      final data = jsonDecode(raw);
      if (data is Map<String, dynamic>) {
        final event = data['event'] ?? data['type'] ?? data['action'];
        debugPrint('[UnityMessage] Event: $event, Data: $data');

        // Handle specific events here
        switch (event) {
          case 'gameFinished':
          case 'game_complete':
          case 'levelComplete':
            // Handle game completion
            break;
          case 'score':
            // Handle score update
            break;
          default:
            debugPrint('[UnityMessage] Unhandled event: $event');
        }
        return;
      }
    } catch (_) {
      // Not JSON, treat as plain string
    }

    // Handle plain string messages
    switch (raw) {
      case 'gameFinished':
      case 'game_complete':
        // Handle game completion
        break;
      default:
        debugPrint('[UnityMessage] Unhandled message: $raw');
    }
  }

  /// Send a message from Flutter to Unity.
  ///
  /// Unity WebGL exposes a `SendMessage` API on the game instance.
  /// We try several common instance names, then fall back to a
  /// `postMessage` that Unity can listen for.
  // ignore: unused_element
  Future<void> _sendToUnity(String message) async {
    final wvc = _wvc;
    if (wvc == null) return;

    // Escape the message for JS
    final escaped = message.replaceAll('\\', '\\\\').replaceAll("'", "\\'").replaceAll('\n', '\\n');

    // Try multiple ways to send to Unity
    final js = '''
    (function() {
      // Try Unity's SendMessage API
      if (window.unityInstance && window.unityInstance.SendMessage) {
        window.unityInstance.SendMessage('GameManager', 'ReceiveFromFlutter', '$escaped');
        return;
      }
      // Try the game instance
      if (window.gameInstance && window.gameInstance.SendMessage) {
        window.gameInstance.SendMessage('GameManager', 'ReceiveFromFlutter', '$escaped');
        return;
      }
      // Fallback: call the early bridge's direct function if present,
      // otherwise postMessage with a prefix the bridge ignores (no echo).
      if (window.__flutterReceive) {
        window.__flutterReceive('$escaped');
      } else {
        window.postMessage('__flutter: $escaped', '*');
      }
    })();
    ''';
    
    try {
      await wvc.evaluateJavascript(source: js);
    } catch (e) {
      developer.log('[SendToUnity] Failed: $e');
    }
  }

  // ── Sensors ───────────────────────────────────────────────────────────────

  void _initSensors() {
    // ── Gyroscope ──
    try {
      _gyroSub =
          gyroscopeEventStream(
            samplingPeriod: const Duration(milliseconds: 16), // ~60 Hz
          ).listen(
            (e) {
              _gx = e.x;
              _gy = e.y;
              _gz = e.z;

              // Integrate angles (simple Euler integration)
              final now = DateTime.now();
              final dt = now.difference(_lastGyroTime).inMicroseconds / 1e6;
              _lastGyroTime = now;

              _alpha = (_alpha + _gz.degrees * dt) % 360;
              _beta = (_beta + _gx.degrees * dt).clamp(-180.0, 180.0);
              _gamma = (_gamma + _gy.degrees * dt).clamp(-90.0, 90.0);

              if (!mounted) return;
              // setState(() => _gyroAvailable = true);
              _sendGyroToJs();
            },
            // onError: (_) => setState(() => _gyroAvailable = false),
          );
    } catch (_) {
      //setState(() => _gyroAvailable = false);
    }

    // ── Accelerometer ──
    try {
      _accelSub = accelerometerEventStream(samplingPeriod: const Duration(milliseconds: 16)).listen((e) {
        _ax = e.x;
        _ay = e.y;
        _az = e.z;
      }, onError: (_) {});
    } catch (_) {}
  }

  /// Push sensor data into the WebView as synthetic browser events.
  void _sendGyroToJs() {
    if (_disposed || !_gyroInjected) return;
    // Skip while a previous call is still crossing the platform channel:
    // dropping a sample is free (the next one carries fresher angles), while
    // queueing one is not.
    if (_jsInFlight) return;

    final now = DateTime.now();
    if (now.difference(_lastJsSend).inMilliseconds < 33) return; // 30 fps cap
    _lastJsSend = now;

    // Rotation rates in deg/s (browser standard)
    final ra = _gz.degrees;
    final rb = _gx.degrees;
    final rg = _gy.degrees;

    final call =
        'if(window.__flutterGyro) window.__flutterGyro('
        '${_alpha.toStringAsFixed(4)},'
        '${_beta.toStringAsFixed(4)},'
        '${_gamma.toStringAsFixed(4)},'
        '${ra.toStringAsFixed(4)},'
        '${rb.toStringAsFixed(4)},'
        '${rg.toStringAsFixed(4)},'
        '${_ax.toStringAsFixed(4)},'
        '${_ay.toStringAsFixed(4)},'
        '${_az.toStringAsFixed(4)});';

    final wvc = _wvc;
    if (wvc == null) return;

    _jsInFlight = true;
    wvc
        .evaluateJavascript(source: call)
        .catchError((_) => null)
        .whenComplete(() => _jsInFlight = false);
  }

  // ── Controls ──────────────────────────────────────────────────────────────

  Future<void> _reload() async {
    // The camera may have been revoked while we were away; re-check before
    // reloading so we show the prompt instead of a black page.
    if (!await Permission.camera.isGranted) {
      if (mounted) {
        setState(() {
          _permissionDenied = true;
          _isLoading = false;
          _hasError = false;
        });
      }
      return;
    }

    if (!mounted) return;
    setState(() {
      _isLoading = true;
      _hasError = false;
      _loadProgress = 0;
      _gyroInjected = false;
    });

    final wvc = _wvc;
    if (wvc == null) {
      await _initWebView();
    } else {
      await wvc.reload();
    }
  }

  // ── Lifecycle ─────────────────────────────────────────────────────────────

  @override
  void dispose() {
    // Set first: a sensor callback already dispatched can still run while we
    // are tearing the controller down, and _sendGyroToJs must bail out.
    _disposed = true;

    WidgetsBinding.instance.removeObserver(this);
    _gyroSub?.cancel();
    _accelSub?.cancel();
    _gyroSub = null;
    _accelSub = null;

    _teardownWebView();

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    //   SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    // Restore full orientation freedom when leaving the screen.
    SystemChrome.setPreferredOrientations(
      [
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]
    );
    super.dispose();
  }

  /// Best-effort native WebView teardown.
  ///
  /// A Unity WebGL scene (renderer, GL context, JS heap) is heavy enough that a
  /// few games in a row used to exhaust the process. InAppWebView disposes its
  /// own native view with the widget, so the channel and delegate teardown is
  /// handled for us — but stopping the bridge's timers and blanking the page
  /// are kept, so the game's memory is released now rather than whenever the
  /// platform reclaims the view.
  ///
  /// Every step is guarded: _wvc is null whenever the camera permission was
  /// refused or the learning object had no mediaFile, and those paths must
  /// still dispose cleanly.
  void _teardownWebView() {
    final wvc = _wvc;
    _wvc = null;
    if (wvc == null) return;

    // These are all async and run unawaited after dispose(), so a rejection
    // would surface as an unhandled error rather than being caught by a
    // try/catch here. Swallow it on the Future instead.
    wvc
        .evaluateJavascript(
          source: 'try{'
              'window.__stopUnityFlush&&window.__stopUnityFlush();'
              'window.__stopUnitySweep&&window.__stopUnitySweep();'
              '}catch(e){}',
        )
        .catchError((_) => null);

    wvc.stopLoading().catchError((_) {});
    wvc
        .loadUrl(urlRequest: URLRequest(url: WebUri('about:blank')))
        .catchError((_) {});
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
            context.pop(true);
          }
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Stack(
            fit: StackFit.expand,
            children: [
              // ── WebView ──
              //  Built only once the camera permission is settled and the
              //  cache purge has finished, so the Unity page never starts
              //  loading before getUserMedia can succeed.
              if (_isWebViewInitialized && _initialUri != null)
                InAppWebView(
                  initialUrlRequest:
                  URLRequest(url: WebUri.uri(_initialUri!)),
                  initialUserScripts: _channelShims,
                  initialSettings: InAppWebViewSettings(
                    javaScriptEnabled: true,
                    transparentBackground: false,
                    supportZoom: false,
                    mediaPlaybackRequiresUserGesture: false,
                    allowsInlineMediaPlayback: true,
                    // The AR page needs the camera without a second
                    // in-page gesture; the OS-level grant already
                    // happened in _requestPermissionsThenLoad.
                    iframeAllow: 'camera; microphone; gyroscope; accelerometer',
                    iframeAllowFullscreen: true,
                    isInspectable: kDebugMode,
                    cacheEnabled: false,
                  ),
                  onWebViewCreated: (controller) {
                    _wvc = controller;
                    controller.addJavaScriptHandler(
                      handlerName: _jsChannel,
                      callback: (args) {
                        if (args.isNotEmpty) {
                          _onJsMessage(args.first.toString());
                        }
                        return null;
                      },
                    );
                    controller.addJavaScriptHandler(
                      handlerName: _consoleChannel,
                      callback: (args) {
                        if (args.isNotEmpty) {
                          debugPrint('[JS] ${args.first}');
                        }
                        return null;
                      },
                    );
                  },
                  // Replaces the console.log monkey-patch the early
                  // bridge used to install for this.
                  onConsoleMessage: (controller, msg) {
                    debugPrint('[JS] ${msg.message}');
                  },
                  onPermissionRequest: (controller, request) async =>
                      PermissionResponse(
                        resources: request.resources,
                        action: PermissionResponseAction.GRANT,
                      ),
                  onProgressChanged: (controller, p) {
                    if (mounted) {
                      setState(() => _loadProgress = p / 100.0);
                    }
                  },
                  onLoadStart: (controller, url) {
                    if (mounted) {
                      setState(() {
                        _isLoading = true;
                        _hasError = false;
                        // The new document has no __flutterGyro yet;
                        // without this a reload kept pushing sensor JS at
                        // a page that could not receive it.
                        _gyroInjected = false;
                      });
                    }
                  },
                  onLoadStop: (controller, url) async {
                    await _injectEarlyBridge(controller);
                    await _injectGyroSupport(controller);
                    if (mounted) setState(() => _isLoading = false);
                  },
                  onReceivedError: (controller, request, error) {
                    if (!(request.isForMainFrame ?? false)) {
                      developer.log(
                          'Ignored subresource error: ${error.description}');
                      return;
                    }
                    developer.log(
                        'WebView main frame failed to load: ${error.type} ${error.description}');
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

              // ── Progress bar ──
              if (_isLoading && _loadProgress > 0 && _loadProgress < 1) Positioned(top: 0, left: 0, right: 0, child: _GlowBar(value: _loadProgress)),

              // ── Loading overlay ──
              if (_isLoading && !_permissionDenied) _buildLoadingOverlay(),

              // ── Camera permission overlay ──
              if (_permissionDenied) _buildPermissionOverlay(),

              // ── Error overlay ──
              if (_hasError && !_permissionDenied) _buildErrorOverlay(),
              _buildTopBar()
            ],
          )
        ),
      ),
    );
  }

  // ── Exit bar ──────────────────────────────────────────────────────────────

  /// A strip the WebView sits below, rather than a button floating over it.
  ///
  /// Learning objects lay their own controls against whichever edges their
  /// layout leaves free, and that changes with the orientation and differs
  /// between objects: this one stacks rotate/tag at the top left in both
  /// orientations, and moves its menu from the bottom in portrait to the right
  /// edge in landscape. Every corner the exit button was tried in collided with
  /// one of those, so instead of hunting for a free one the space is taken out
  /// of the WebView's viewport and the object reflows below it.
  ///
  /// Always present, including while loading and behind the permission and
  /// error overlays, so there is never a state the user cannot leave from.
  Widget _buildTopBar() {
    bool isRTL =widget.lo.lang =='ar';
    return Positioned(
      top: MediaQuery.of(context).viewPadding.top + edge * 0.9,
      right: isRTL
          ? (MediaQuery.of(context).viewPadding.right/2) + edge * 1.5
          : null,
      left: isRTL
          ? null
          : (MediaQuery.of(context).viewPadding.left/2)  + edge * 1.5,
        child: XButton(
          onTap: () {
            if (mounted) {
              context.pop(true);
            }
          },
        ),

    );
  }

  // ── Loading overlay ───────────────────────────────────────────────────────

  Widget _buildLoadingOverlay() {
    return Container(
      color: blackColor.withValues(alpha: 0.95),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Loader(color: mainBlueColor),
            const SizedBox(height: 20),
            SubTitleText(text: 'loading'.tr()),
            const SizedBox(height: 6),
            _PulsingPercent(progress: _loadProgress, color: mainBlueColor),
          ],
        ),
      ),
    );
  }

  // ── Camera permission overlay ─────────────────────────────────────────────

  Widget _buildPermissionOverlay() {
    return Container(
      color: blackColor.withValues(alpha: 0.96),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.no_photography_outlined, size: 44, color: secBlueColor),
              const SizedBox(height: 16),
              Text(
                'camera_permission_required'.tr(),
                textAlign: TextAlign.center,
                style: TextStyle(color: whiteColor, fontSize: 15, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 24),
              PressScale(
                onTap: _openAppSettingsForCamera,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                  decoration: BoxDecoration(
                    color: mainBlueColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: mainBlueColor, width: 1.5),
                    boxShadow: [BoxShadow(color: secBlueColor, blurRadius: 16)],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.settings_outlined, color: mainBlueColor, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        'open_settings'.tr(),
                        style: TextStyle(color: mainBlueColor, fontWeight: FontWeight.w700, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Error overlay ─────────────────────────────────────────────────────────

  Widget _buildErrorOverlay() {
    return Container(
      color: blackColor.withValues(alpha: 0.96),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.wifi_off_rounded, size: 44, color: secBlueColor),
              const SizedBox(height: 16),
              const Text(
                'Failed to load',
                style: TextStyle(color: whiteColor, fontSize: 17, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(
                _errorMessage,
                textAlign: TextAlign.center,
                style: TextStyle(color: secBlueColor, fontSize: 12),
              ),
              const SizedBox(height: 24),
              PressScale(
                onTap: _reload,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                  decoration: BoxDecoration(
                    color: mainBlueColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: mainBlueColor, width: 1.5),
                    boxShadow: [BoxShadow(color: secBlueColor, blurRadius: 16)],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.refresh, color: mainBlueColor, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        'retry'.tr(),
                        style: TextStyle(color: mainBlueColor, fontWeight: FontWeight.w700, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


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
    duration: const Duration(milliseconds: 1400),
  )..repeat(reverse: true);

  late final Animation<double> _anim =
      Tween<double>(begin: 0.5, end: 1.0).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));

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

// ─── Glow progress bar ────────────────────────────────────────────────────────

class _GlowBar extends StatelessWidget {
  final double value;
  const _GlowBar({required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 3,
      decoration: BoxDecoration(boxShadow: [BoxShadow(color: secBlueColor, blurRadius: 6)]),
      child: LinearProgressIndicator(value: value, backgroundColor: Colors.transparent, valueColor: AlwaysStoppedAnimation<Color>(mainBlueColor), minHeight: 3),
    );
  }
}



extension on num {
  double get degrees => this * 180.0 / math.pi;
}
