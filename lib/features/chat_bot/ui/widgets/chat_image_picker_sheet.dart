import 'dart:io';

import 'package:cunning_document_scanner/cunning_document_scanner.dart';
import 'package:flutter/material.dart';

/// Launches the native document scanner (edge detection, perspective crop and
/// enhancement) and returns each scanned page through [onImageSelected].
///
/// Replaces the previous custom camera/gallery sheet — scanning, cropping and
/// enhancement are all handled by the native scanner UI.
class ChatImagePickerSheet {
  const ChatImagePickerSheet._();

  /// Opens the native scanner. Gallery import is enabled so the user can either
  /// scan with the camera or pick an existing image and still get the
  /// crop/enhance step. Each resulting page is reported via [onImageSelected].
  static Future<void> show(
    BuildContext context, {
    required void Function(File image) onImageSelected,
  }) async {
    List<String>? pictures;
    try {
      pictures = await CunningDocumentScanner.getPictures(
        scannerSource: ScannerSource.cameraAndGallery,
      );
    } catch (_) {
      // User cancelled or the scanner failed — nothing to send.
      return;
    }

    if (pictures == null || pictures.isEmpty) return;

    for (final path in pictures) {
      onImageSelected(File(path));
    }
  }
}
