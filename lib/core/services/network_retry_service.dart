import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/widgets.dart';

/// A singleton service that monitors network connectivity and broadcasts
/// "connectivity restored" events so that subscribers (screens, widgets)
/// can re-fetch data that failed while the device was offline.
class NetworkRetryService {
  NetworkRetryService._() {
    _init();
  }

  static final NetworkRetryService _instance = NetworkRetryService._();
  static NetworkRetryService get instance => _instance;

  final StreamController<void> _controller =
      StreamController<void>.broadcast();
  StreamSubscription<List<ConnectivityResult>>? _subscription;
  Timer? _pollTimer;
  Timer? _debounceTimer;

  /// Tracks whether an offline failure occurred or device is disconnected.
  bool _isOffline = false;

  /// A broadcast stream that emits an event every time the device transitions
  /// from **offline → online**.
  Stream<void> get onConnectivityRestored => _controller.stream;

  /// Explicitly mark that an offline failure or state was encountered.
  /// Starts background polling to guarantee detection on all devices (Oppo, Xiaomi, etc.).
  void markOffline() {
    if (!_isOffline) {
      debugPrint('🌐 NetworkRetryService: marked OFFLINE');
      _isOffline = true;
      _startPolling();
    }
  }

  Future<void> _init() async {
    _subscription =
        Connectivity().onConnectivityChanged.listen(_onConnectivityChanged);
    await _checkNetwork();
  }

  void _startPolling() {
    _pollTimer?.cancel();
    // Poll every 2 seconds while offline to detect restoration reliably across all Android/iOS OEM skins
    _pollTimer = Timer.periodic(const Duration(seconds: 2), (_) {
      _checkNetwork();
    });
  }

  void _stopPolling() {
    _pollTimer?.cancel();
    _pollTimer = null;
  }

  Future<void> _checkNetwork() async {
    try {
      final results = await Connectivity().checkConnectivity();
      final hasInterface = results.any((r) => r != ConnectivityResult.none);

      if (hasInterface) {
        if (_isOffline) {
          _triggerRestored();
        }
      } else {
        markOffline();
      }
    } catch (_) {}
  }

  void _onConnectivityChanged(List<ConnectivityResult> results) {
    final hasInterface = results.any((r) => r != ConnectivityResult.none);
    debugPrint('🌐 Connectivity changed: hasInterface=$hasInterface, _isOffline=$_isOffline');

    if (hasInterface && _isOffline) {
      _triggerRestored();
    } else if (!hasInterface) {
      markOffline();
    }
  }

  void _triggerRestored() {
    _stopPolling();
    _isOffline = false;
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      debugPrint('🔄 Internet restored – broadcasting retry event');
      if (!_controller.isClosed) {
        _controller.add(null);
      }
    });
  }

  /// Call when the app is shutting down to free resources.
  void dispose() {
    _stopPolling();
    _debounceTimer?.cancel();
    _subscription?.cancel();
    _subscription = null;
    _controller.close();
  }
}

/// A mixin that can be added to any [StatefulWidget]'s [State] to automatically
/// trigger [onNetworkRestored] whenever internet connection is restored.
mixin AutoRetryOnNetworkMixin<T extends StatefulWidget> on State<T> {
  StreamSubscription<void>? _networkSubscription;

  @override
  void initState() {
    super.initState();
    _networkSubscription = NetworkRetryService.instance.onConnectivityRestored
        .listen((_) {
      if (mounted) {
        onNetworkRestored();
      }
    });
  }

  /// Callback executed when internet connection is restored.
  /// Override this in your [State] to re-fetch data.
  void onNetworkRestored();

  @override
  void dispose() {
    _networkSubscription?.cancel();
    super.dispose();
  }
}
