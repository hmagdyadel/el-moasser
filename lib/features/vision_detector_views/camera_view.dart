import 'dart:developer';
import 'dart:io';
import 'package:camera/camera.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_mlkit_commons/google_mlkit_commons.dart';

import '../../core/constants/dimensions_constants.dart';
import '../../core/helpers/extensions.dart';
import '../../core/theming/managers/color_manager.dart';
import '../../core/theming/managers/font_size_manager.dart';
import '../../core/theming/widgets/subtitle_text.dart';
import '../../generated/assets.dart';

class CameraView extends StatefulWidget {
  const CameraView(
      {super.key,
      required this.customPaint,
      required this.onImage,
      this.onCameraFeedReady,
      this.onDetectorViewModeChanged,
      this.onCameraLensDirectionChanged,
      this.initialCameraLensDirection = CameraLensDirection.back,
      this.hintText});

  final CustomPaint? customPaint;
  final Function(InputImage inputImage) onImage;
  final VoidCallback? onCameraFeedReady;
  final VoidCallback? onDetectorViewModeChanged;
  final Function(CameraLensDirection direction)? onCameraLensDirectionChanged;
  final CameraLensDirection initialCameraLensDirection;
  final String? hintText;

  @override
  State<CameraView> createState() => _CameraViewState();
}

class _CameraViewState extends State<CameraView> with WidgetsBindingObserver {
  static List<CameraDescription> _cameras = [];
  CameraController? _controller;
  int _cameraIndex = -1;
  double currentZoomLevel = 1.0;
  double minAvailableZoom = 1.0;
  double maxAvailableZoom = 1.0;
  double minAvailableExposureOffset = 0.0;
  double maxAvailableExposureOffset = 0.0;
  double currentExposureOffset = 0.0;
  bool changingCameraLens = false;
  bool _torchOn = false;

  /// Our labels are dot-matrix printed with broken bars, so the code needs to
  /// fill a good part of the sensor. Kept modest on purpose: the OCR fallback
  /// has to fit all 16 printed digits in frame at once, and a tighter crop made
  /// users frame the number too closely to read it whole.
  static const double _scanZoom = 1.5;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initialize();
  }

  void _initialize() async {
    if (_cameras.isEmpty) {
      try {
        _cameras = await availableCameras();
      } catch (e) {
        log('camera');
      }
    }
    for (var i = 0; i < _cameras.length; i++) {
      if (_cameras[i].lensDirection == widget.initialCameraLensDirection) {
        _cameraIndex = i;
        break;
      }
    }
    if (_cameraIndex != -1) {
      _startLiveFeed();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    // debugPrint('leave camera ${SystemUiMode}');
    //
    // SystemChrome.setEnabledSystemUIMode(
    //   SystemUiMode.leanBack,
    // );
    _stopLiveFeed();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final CameraController? cameraController = _controller;

    // App state changed before we got the chance to initialize.
    if (cameraController == null || !cameraController.value.isInitialized) {
      if (state == AppLifecycleState.resumed) {
        _initialize();
      }
      return;
    }

    if (state == AppLifecycleState.inactive || state == AppLifecycleState.paused) {
      _stopLiveFeed();
    } else if (state == AppLifecycleState.resumed) {
      _initialize();
    }
  }

  @override
  Widget build(BuildContext context) {
    return _buildCameraWithOverlay();
  }

  Widget _buildCameraWithOverlay() {
    if (_cameras.isEmpty) return Container();
    if (_controller == null) return Container();
    if (_controller?.value.isInitialized == false) return Container();

    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        // Camera preview as base layer
        Positioned.fill(
          child: changingCameraLens
              ? const Center(
                  child: Text('Changing camera lens', style: TextStyle(color: Colors.white)),
                )
              : CameraPreview(
                  _controller!,
                  child: LayoutBuilder(
                    builder: (context, constraints) => GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTapDown: (details) => _focusOnTap(details, constraints),
                      child: widget.customPaint,
                    ),
                  ),
                ),
        ),

        // SVG overlay (with transparent window)
        Positioned.fill(
          child: Opacity(
            opacity: 0.5,
            child: SvgPicture.asset(
              Assets.svgsBarcodeLayout,
              width: width.w,
              height: height.h,
              fit: BoxFit.cover,

              // The SVG should have a transparent "window" in the center
              // The camera will be visible through this transparent area
            ),
          ),
        ),

        // Blue header for instructions
        Positioned(
          top: 90,
          left: 0,
          right: 0,
          child: Container(
            padding: EdgeInsets.only(top: 80, left: 20, right: 20, bottom: 20),
            //color: blue900,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: edge),
                SubTitleText(
                  text: widget.hintText ?? "scan_qr_barcode_hint".tr(),
                  color: whiteColor,
                  fontSize: text20,
                ),
                SizedBox(height: edge / 2),
                SubTitleText(
                  text: "scan_faint_print_tip".tr(),
                  color: whiteColor,
                  fontSize: text14,
                )
              ],
            ),
          ),
        ),

        // Torch toggle: raises dot-to-paper contrast on faint prints, which is
        // the main thing stopping these labels from decoding.
        Positioned(
          top: 60,
          left: 20,
          child: SizedBox(
            height: 50.0,
            width: 50.0,
            child: FloatingActionButton(
              elevation: 0,
              shape: const CircleBorder(),
              heroTag: Object(),
              onPressed: _toggleTorch,
              backgroundColor: _torchOn ? mainBlueColor : blue50,
              child: Icon(
                _torchOn ? Icons.flash_on : Icons.flash_off,
                color: _torchOn ? whiteColor : mainBlueColor,
              ),
            ),
          ),
        ),

        // X close button in top-right
        Positioned(
          top: 60,
          right: 20,
          child: SizedBox(
            height: 50.0,
            width: 50.0,
            child: FloatingActionButton(
              elevation: 0,
              shape: const CircleBorder(),
              heroTag: Object(),
              onPressed: () => context.pop(),
              backgroundColor: blue50,
              child: SvgPicture.asset(
                Assets.svgsCloseIcon,
                colorFilter: ColorFilter.mode(mainBlueColor, BlendMode.srcIn),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future _startLiveFeed() async {
    final camera = _cameras[_cameraIndex];

    await _stopLiveFeed();

    final CameraController cameraController = CameraController(
      camera,
      // veryHigh gives poorly printed QR codes more pixels per module.
      // Do NOT set it to ResolutionPreset.max because for some phones does NOT work.
      ResolutionPreset.veryHigh,
      enableAudio: false,
      imageFormatGroup: Platform.isAndroid ? ImageFormatGroup.nv21 : ImageFormatGroup.bgra8888,
    );
    _controller = cameraController;

    try {
      await cameraController.initialize();
      if (!mounted) {
        return;
      }

      currentZoomLevel = await cameraController.getMinZoomLevel();
      minAvailableZoom = currentZoomLevel;
      maxAvailableZoom = await cameraController.getMaxZoomLevel();

      currentExposureOffset = 0.0;
      minAvailableExposureOffset = await cameraController.getMinExposureOffset();
      maxAvailableExposureOffset = await cameraController.getMaxExposureOffset();

      // Faint dot-matrix bars need continuous refocus and a tight framing to
      // resolve at all. Each of these is best-effort: some devices reject a
      // mode outright, and a failure here must not kill the scanner.
      try {
        await cameraController.setFocusMode(FocusMode.auto);
      } catch (e) {
        debugPrint('Focus mode unsupported: $e');
      }
      try {
        await cameraController.setExposureMode(ExposureMode.auto);
      } catch (e) {
        debugPrint('Exposure mode unsupported: $e');
      }
      try {
        final zoom = _scanZoom.clamp(minAvailableZoom, maxAvailableZoom);
        await cameraController.setZoomLevel(zoom);
        currentZoomLevel = zoom;
      } catch (e) {
        debugPrint('Zoom unsupported: $e');
      }
      // Restore the torch across the lifecycle restarts that stop the feed.
      if (_torchOn) {
        try {
          await cameraController.setFlashMode(FlashMode.torch);
        } catch (e) {
          debugPrint('Torch unsupported: $e');
          _torchOn = false;
        }
      }

      await cameraController.startImageStream(_processCameraImage);

      if (widget.onCameraFeedReady != null) {
        widget.onCameraFeedReady!();
      }
      if (widget.onCameraLensDirectionChanged != null) {
        widget.onCameraLensDirectionChanged!(camera.lensDirection);
      }
      setState(() {});
    } on CameraException catch (e) {
      debugPrint('Camera error: ${e.code}, ${e.description}');
      // Handle permission denied or other camera errors
      if (mounted) {
        setState(() {});
      }
    } catch (e) {
      debugPrint('General camera error: $e');
    }
  }

  Future _stopLiveFeed() async {
    final CameraController? cameraController = _controller;
    _controller = null;
    if (cameraController != null) {
      try {
        if (cameraController.value.isStreamingImages) {
          await cameraController.stopImageStream();
        }
      } catch (e) {
        debugPrint('Error stopping image stream: $e');
      }
      try {
        await cameraController.dispose();
      } catch (e) {
        debugPrint('Error disposing camera: $e');
      }
    }
  }

  /// Lets the user pin focus and metering onto the barcode itself. Autofocus
  /// tends to hunt for the whole white page, leaving the faint bars soft.
  Future<void> _focusOnTap(TapDownDetails details, BoxConstraints constraints) async {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) return;

    final point = Offset(
      (details.localPosition.dx / constraints.maxWidth).clamp(0.0, 1.0),
      (details.localPosition.dy / constraints.maxHeight).clamp(0.0, 1.0),
    );

    try {
      await controller.setFocusPoint(point);
      await controller.setExposurePoint(point);
    } catch (e) {
      debugPrint('Tap to focus unsupported: $e');
    }
  }

  Future<void> _toggleTorch() async {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) return;

    final next = !_torchOn;
    try {
      await controller.setFlashMode(next ? FlashMode.torch : FlashMode.off);
      if (mounted) setState(() => _torchOn = next);
    } catch (e) {
      debugPrint('Torch toggle failed: $e');
    }
  }

  void _processCameraImage(CameraImage image) {
    final inputImage = _inputImageFromCameraImage(image);
    if (inputImage == null) return;
    widget.onImage(inputImage);
  }

  final _orientations = {
    DeviceOrientation.portraitUp: 0,
    DeviceOrientation.landscapeLeft: 90,
    DeviceOrientation.portraitDown: 180,
    DeviceOrientation.landscapeRight: 270,
  };

  InputImage? _inputImageFromCameraImage(CameraImage image) {
    if (_controller == null) return null;
    final camera = _cameras[_cameraIndex];
    final sensorOrientation = camera.sensorOrientation;
    InputImageRotation? rotation;
    if (Platform.isIOS) {
      // bgra8888 frames arrive already oriented for the portrait-locked
      // scanner, so declaring the sensor orientation here rotates them by 90°
      // and breaks QR detection.
      rotation = InputImageRotation.rotation0deg;
    } else if (Platform.isAndroid) {
      var rotationCompensation = _orientations[_controller!.value.deviceOrientation];
      if (rotationCompensation == null) return null;
      if (camera.lensDirection == CameraLensDirection.front) {
        // front-facing
        rotationCompensation = (sensorOrientation + rotationCompensation) % 360;
      } else {
        // back-facing
        rotationCompensation = (sensorOrientation - rotationCompensation + 360) % 360;
      }
      rotation = InputImageRotationValue.fromRawValue(rotationCompensation);
    }
    if (rotation == null) return null;

    final format = InputImageFormatValue.fromRawValue(image.format.raw);

    if (format == null || (Platform.isAndroid && format != InputImageFormat.nv21) || (Platform.isIOS && format != InputImageFormat.bgra8888)) return null;

    if (image.planes.length != 1) return null;
    final plane = image.planes.first;

    // compose InputImage using bytes
    return InputImage.fromBytes(
      bytes: plane.bytes,
      metadata: InputImageMetadata(
        size: Size(image.width.toDouble(), image.height.toDouble()),
        rotation: rotation, // used only in Android
        format: format, // used only in iOS
        bytesPerRow: plane.bytesPerRow, // used only in iOS
      ),
    );
  }
}
// Widget detectionViewModeToggle() => Positioned(
//       bottom: 8,
//       left: 8,
//       child: SizedBox(
//         height: 50.0,
//         width: 50.0,
//         child: FloatingActionButton(
//           heroTag: Object(),
//           onPressed: widget.onDetectorViewModeChanged,
//           backgroundColor: Colors.black54,
//           child: const Icon(
//             Icons.photo_library_outlined,
//             size: 25,
//           ),
//         ),
//       ),
//     );

// Widget switchLiveCameraToggle() => Positioned(
//       bottom: 8,
//       right: 8,
//       child: SizedBox(
//         height: 50.0,
//         width: 50.0,
//         child: FloatingActionButton(
//           heroTag: Object(),
//           onPressed: _switchLiveCamera,
//           backgroundColor: Colors.black54,
//           child: Icon(
//             Platform.isIOS ? Icons.flip_camera_ios_outlined : Icons.flip_camera_android_outlined,
//             size: 25,
//           ),
//         ),
//       ),
//     );

// Widget zoomControl() => Positioned(
//       bottom: 16,
//       left: 0,
//       right: 0,
//       child: Align(
//         alignment: Alignment.bottomCenter,
//         child: SizedBox(
//           width: 250,
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Expanded(
//                 child: Slider(
//                   value: _currentZoomLevel,
//                   min: _minAvailableZoom,
//                   max: _maxAvailableZoom,
//                   activeColor: Colors.white,
//                   inactiveColor: Colors.white30,
//                   onChanged: (value) async {
//                     setState(() {
//                       _currentZoomLevel = value;
//                     });
//                     await _controller?.setZoomLevel(value);
//                   },
//                 ),
//               ),
//               Container(
//                 width: 50,
//                 decoration: BoxDecoration(
//                   color: Colors.black54,
//                   borderRadius: BorderRadius.circular(10.0),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Center(
//                     child: Text(
//                       '${_currentZoomLevel.toStringAsFixed(1)}x',
//                       style: const TextStyle(color: Colors.white),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );

// Widget exposureControl() => Positioned(
//       top: 40,
//       right: 8,
//       child: ConstrainedBox(
//         constraints: const BoxConstraints(
//           maxHeight: 250,
//         ),
//         child: Column(children: [
//           Container(
//             width: 55,
//             decoration: BoxDecoration(
//               color: Colors.black54,
//               borderRadius: BorderRadius.circular(10.0),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Center(
//                 child: Text(
//                   '${_currentExposureOffset.toStringAsFixed(1)}x',
//                   style: const TextStyle(color: Colors.white),
//                 ),
//               ),
//             ),
//           ),
//           Expanded(
//             child: RotatedBox(
//               quarterTurns: 3,
//               child: SizedBox(
//                 height: 30,
//                 child: Slider(
//                   value: _currentExposureOffset,
//                   min: _minAvailableExposureOffset,
//                   max: _maxAvailableExposureOffset,
//                   activeColor: Colors.white,
//                   inactiveColor: Colors.white30,
//                   onChanged: (value) async {
//                     setState(() {
//                       _currentExposureOffset = value;
//                     });
//                     await _controller?.setExposureOffset(value);
//                   },
//                 ),
//               ),
//             ),
//           )
//         ]),
//       ),
//     );
// Future _switchLiveCamera() async {
//   setState(() => _changingCameraLens = true);
//   _cameraIndex = (_cameraIndex + 1) % _cameras.length;
//
//   await _stopLiveFeed();
//   await _startLiveFeed();
//   setState(() => _changingCameraLens = false);
// }
//}
