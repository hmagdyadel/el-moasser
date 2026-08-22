import 'dart:async';

import 'package:camera/camera.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/models/success_screen_arguments.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_barcode_scanning/google_mlkit_barcode_scanning.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:collection/collection.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../core/theming/widgets/success_screen.dart';
import '../../generated/assets.dart';
import 'detector_view.dart';
import 'painters/barcode_detector_painter.dart';
import 'widgets/detected_number_sheet.dart';

class BarcodeScannerView extends StatefulWidget {
  final String? hintText;
  const BarcodeScannerView({super.key, this.hintText});

  @override
  State<BarcodeScannerView> createState() => _BarcodeScannerViewState();
}

class _BarcodeScannerViewState extends State<BarcodeScannerView>
    with WidgetsBindingObserver {
  // Restricting the formats keeps ML Kit from splitting its per-frame budget
  // across all ~13 decoders, which matters for our low-quality prints.
  final BarcodeScanner barcodeScanner = BarcodeScanner(
    formats: [
      BarcodeFormat.qrCode,
      BarcodeFormat.code128,
      BarcodeFormat.code39,
      BarcodeFormat.ean13,
    ],
  );
  final List<Barcode> barcodes = [];

  bool _canProcess = true;
  bool _isBusy = false;
  bool _hasPopped = false;

  /// How many times a value must decode before we accept it. A damaged print
  /// can yield a checksum-valid but wrong read on a single frame, so we require
  /// agreement across frames instead of trusting the first hit.
  static const int _requiredAgreeingReads = 2;

  /// Decoded value -> how many frames produced it.
  final Map<String, int> _votes = {};

  /// OCR fallback. When the bars are too broken to decode, the digits printed
  /// beside them are usually still legible, so after a grace period we start
  /// reading those in parallel. The barcode scanner keeps running and still
  /// wins outright if it ever succeeds.
  final TextRecognizer _textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);

  /// How long to let the barcode decoder work alone before also trying OCR.
  static const Duration _ocrFallbackDelay = Duration(seconds: 6);

  /// The printed barcode number is a fixed-width run of digits; anything else
  /// OCR picks off the page (prices, lesson numbers) is not a candidate.
  static const int _barcodeDigits = 16;

  /// Any run of digits on the page; length is checked separately so a run that
  /// OCR merged with neighbouring text can still be rejected cleanly.
  static final RegExp _digitRun = RegExp(r'\d+');

  /// Dotted glyphs rarely produce the *same* misread twice, so demanding many
  /// identical frames meant a candidate almost never accumulated votes. Two is
  /// enough to filter one-off noise; the user confirms the digits regardless.
  static const int _requiredOcrReads = 2;

  /// How far off [_barcodeDigits] a reading may be and still be offered for
  /// correction. OCR commonly drops or doubles one dotted digit.
  static const int _lengthTolerance = 2;

  final Map<String, int> _ocrVotes = {};
  Timer? _ocrFallbackTimer;
  bool _ocrEnabled = false;
  bool _isConfirming = false;

  bool _hasCameraPermission = false;
  bool _checkingPermission = true;

  CustomPaint? _customPaint;
  String? _text;

  CameraLensDirection _cameraLensDirection =
      CameraLensDirection.back;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _checkPermission();
    _startOcrFallbackTimer();
  }

  void _startOcrFallbackTimer() {
    _ocrFallbackTimer?.cancel();
    _ocrFallbackTimer = Timer(_ocrFallbackDelay, () {
      if (!mounted || _hasPopped) return;
      setState(() => _ocrEnabled = true);
    });
  }

  // فقط check
  Future<void> _checkPermission() async {
    var status = await Permission.camera.status;

    if (status.isDenied || status.isRestricted || status.isLimited) {
      status = await Permission.camera.request();
    }

    if (!mounted) return;

    setState(() {
      _hasCameraPermission = status.isGranted;
      _checkingPermission = false;
    });
  }


  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.resumed) {
      // Don't disturb an open confirmation sheet: resetting here would resume
      // detection underneath it and re-trigger on the value being confirmed.
      if (_isConfirming) return;

      _hasPopped = false;
      _checkPermission();
      if (!_ocrEnabled) _startOcrFallbackTimer();
    }
  }

  @override
  void dispose() {
    closeAll();
    super.dispose();
  }

  void closeAll() {
    _canProcess = false;
    _ocrFallbackTimer?.cancel();
    barcodeScanner.close();
    _textRecognizer.close();
    barcodes.clear();
    _votes.clear();
    _ocrVotes.clear();
    WidgetsBinding.instance.removeObserver(this);
  }

  @override
  Widget build(BuildContext context) {
    if (_checkingPermission) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (!_hasCameraPermission) {
      return Scaffold(
        body: SuccessScreen(
          arguments: SuccessScreenArguments(
            lottieUrl:  Assets.lottieFilesAccountBan,
            title: 'camera_permission_required'.tr(),
            buttonText: 'open_settings'.tr(),
            headTitle: '',
            secondButtonFun: ()=>context.pop(),
            secondButtonText: "back".tr(),
            fun: openAppSettings,

          ),
        )
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: DetectorView(
          title: 'Barcode Scanner',
          customPaint: _customPaint,
          text: _text,
          onImage: _processImage,
          initialCameraLensDirection: _cameraLensDirection,
          onCameraLensDirectionChanged: (value) =>
          _cameraLensDirection = value,
          // Once OCR kicks in the user has to aim at the digits, not the bars.
          hintText: _ocrEnabled
              ? "scan_trying_number".tr()
              : widget.hintText,
        ),
      ),
    );
  }

  /// Reads the digits printed beside the bars. Runs only after the barcode
  /// decoder has had [_ocrFallbackDelay] to succeed on its own.
  Future<void> _processOcr(InputImage inputImage) async {
    final recognized = await _textRecognizer.processImage(inputImage);

    if (kDebugMode && recognized.text.trim().isNotEmpty) {
      debugPrint('[scanner] OCR raw: ${recognized.text.replaceAll('\n', ' | ')}');
    }

    // Work line by line: the barcode number is printed as one run, and joining
    // the whole block would glue unrelated numbers together.
    for (final block in recognized.blocks) {
      for (final line in block.lines) {
        final digitsOnly = line.text.replaceAll(RegExp(r'[^\d]'), '');
        if (digitsOnly.isEmpty) continue;

        if (kDebugMode) {
          debugPrint('[scanner] digits: $digitsOnly (len ${digitsOnly.length})');
        }

        for (final match in _digitRun.allMatches(digitsOnly)) {
          final candidate = match.group(0)!;
          if (!_isAcceptableLength(candidate)) continue;

          final agreeing = (_ocrVotes[candidate] ?? 0) + 1;
          _ocrVotes[candidate] = agreeing;

          if (kDebugMode) {
            debugPrint('[scanner] candidate $candidate -> $agreeing/$_requiredOcrReads');
          }

          if (agreeing >= _requiredOcrReads) {
            await _confirmDetectedNumber(candidate);
            return;
          }
        }
      }
    }
  }

  /// OCR frequently drops or doubles a dotted glyph, so an exact-length filter
  /// discards readings that are one digit off but otherwise correctable. The
  /// user confirms every candidate anyway, so a small tolerance is safe here
  /// while the sheet still enforces the exact length before submitting.
  bool _isAcceptableLength(String candidate) {
    final delta = (candidate.length - _barcodeDigits).abs();
    return delta <= _lengthTolerance;
  }

  /// Never returns an OCR result straight to the caller: the user has to see
  /// the digits and accept or correct them first.
  Future<void> _confirmDetectedNumber(String number) async {
    if (_isConfirming || _hasPopped || !mounted) return;

    // Pause detection while the sheet is up so frames stop piling up behind it.
    _isConfirming = true;
    _canProcess = false;

    final confirmed = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => DetectedNumberSheet(
        detectedNumber: number,
        expectedLength: _barcodeDigits,
      ),
    );

    if (!mounted) return;

    if (confirmed != null && confirmed.isNotEmpty) {
      _hasPopped = true;
      closeAll();
      Navigator.pop(context, confirmed);
      return;
    }

    // Dismissed: drop the rejected reading and resume scanning.
    _ocrVotes.clear();
    _isConfirming = false;
    _canProcess = true;
  }

  Future<void> _processImage(InputImage inputImage) async {
    if (!_canProcess || _isBusy || _hasPopped || _isConfirming) return;

    _isBusy = true;
    barcodes.clear();

    try {
      // No setState before decoding: rebuilding on every frame throttled the
      // scanner down to a few frames per second, and damaged codes need many
      // attempts to land one readable frame.
      _text = '';

      final result = await barcodeScanner.processImage(inputImage);
      barcodes.addAll(result);

      final size = inputImage.metadata?.size;
      final rotation = inputImage.metadata?.rotation;

      if (size != null && rotation != null) {
        final painter = BarcodeDetectorPainter(
          barcodes,
          size,
          rotation,
          _cameraLensDirection,
        );

        final value = barcodes
            .lastWhereOrNull((b) => b.displayValue != null)
            ?.displayValue;

        if (value != null && value.isNotEmpty) {
          final agreeing = (_votes[value] ?? 0) + 1;
          _votes[value] = agreeing;

          if (agreeing >= _requiredAgreeingReads && !_hasPopped && mounted) {
            _hasPopped = true;
            closeAll();
            Navigator.pop(context, value);
            return;
          }
        }

        // Only repaint when there is something to draw, or to clear a
        // previously drawn overlay. Rebuilding on every empty frame would
        // throttle the scanner again.
        if (mounted && (barcodes.isNotEmpty || _customPaint != null)) {
          setState(() {
            _customPaint = barcodes.isEmpty
                ? null
                : CustomPaint(painter: painter);
          });
        }
      }

      // The bars did not decode on this frame; try the printed digits instead.
      if (_ocrEnabled && barcodes.isEmpty && !_hasPopped && !_isConfirming) {
        await _processOcr(inputImage);
      }
    } finally {
      _isBusy = false;
    }
  }
}