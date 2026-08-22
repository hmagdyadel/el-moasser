import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkCheckService {
  NetworkCheckService._(); // private constructor (no instances)

  static final Connectivity _connectivity = Connectivity();

  /// Check if device is connected to internet
  static Future<bool> isNetworkConnected() async {
    final result = await _connectivity.checkConnectivity();
    return !result.contains(ConnectivityResult.none);
  }

  /// Optional: listen to network changes
  static Stream<bool> networkStatusStream() {
    return _connectivity.onConnectivityChanged
        .map((result) => !result.contains(ConnectivityResult.none))
        .distinct();
  }
}
