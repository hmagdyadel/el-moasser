import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:el_moasser_app/core/helpers/device_utilities.dart';
import 'package:el_moasser_app/core/theming/widgets/recording_widget.dart';
import 'package:flutter/material.dart';

import '../../constants/dimensions_constants.dart';
import 'connection_banner_wrapper.dart';

class NetworkAwareBuilder extends StatefulWidget {
  final Widget myChild;

  const NetworkAwareBuilder({
    super.key,
    required this.myChild,
  });

  @override
  State<NetworkAwareBuilder> createState() => _NetworkAwareBuilderState();
}

class _NetworkAwareBuilderState extends State<NetworkAwareBuilder> {
  final Connectivity _connectivity = Connectivity();

  late StreamSubscription<List<ConnectivityResult>> _subscription;

  bool _isConnected = true;

  @override
  void initState() {
    super.initState();

    _initializeConnectivity();

    _subscription =
        _connectivity.onConnectivityChanged.listen((results) {
          if (!mounted) return;

          setState(() {
            _isConnected = !results.contains(ConnectivityResult.none);

          });
        });
  }

  Future<void> _initializeConnectivity() async {
    final results = await _connectivity.checkConnectivity();

    if (!mounted) return;

    setState(() {
      _isConnected = !results.contains(ConnectivityResult.none);
    });
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ConnectionBannerWrapper(
      isConnected: _isConnected,
      edge: edge,
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: TextScaler.noScaling,
          boldText: false,
          devicePixelRatio: 1.0,
        ),
        child: ValueListenableBuilder<bool>(
          valueListenable: DeviceUtilities().isRecordingNotifier,
          builder: (context, isRecording, _) {
            return Stack(
              children: [
                widget.myChild,
                if (isRecording) const RecordingOverlay(),
              ],
            );
          },
        ),
      ),
    );
  }
}