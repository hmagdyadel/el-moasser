// image_picker_service.dart
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../helpers/file_utilities.dart';

class ImagePickerService {
  static final ImagePickerService _instance = ImagePickerService._internal();

  factory ImagePickerService() => _instance;

  ImagePickerService._internal();

  final ImagePicker _picker = ImagePicker();

  Future<XFile?> pickAndCompressImage({
    required ImageSource source,
    double maxSizeInMB = 5.0,
    int initialQuality = 95,
    int minQuality = 10,
  }) async {
    try {
      // Pick image
      final picked = await _picker.pickImage(source: source);

      if (picked == null) {
        debugPrint('❌ No image selected');
        return null;
      }

      File imageFile = File(picked.path);

      // Print size before compression
      final beforeSize = await imageFile.length();
      debugPrint(
        '📸 Original Image Size: ${(beforeSize / (1024 * 1024)).toStringAsFixed(2)} MB',
      );

      // Compress until < maxSizeInMB
      final maxSizeInBytes = (maxSizeInMB * 1024 * 1024).toInt();
      int quality = initialQuality;

      while (await imageFile.length() > maxSizeInBytes &&
          quality > minQuality) {
        // Create a new temp file for each compression step
        final tempDir = await getTemporaryDirectory();
        final targetPath = p.join(
          tempDir.path,
          'compressed_${DateTime.now().millisecondsSinceEpoch}.jpg',
        );

        final compressed = await FlutterImageCompress.compressAndGetFile(
          imageFile.path,
          targetPath,
          quality: quality,
        );

        if (compressed == null) {
          debugPrint('⚠️ Compression failed at quality $quality');
          break;
        }

        // Delete the previous intermediate file if it's not the original picked file
        if (imageFile.path != picked.path) {
          await FileUtilities.safeDelete(imageFile.path);
        }

        imageFile = File(compressed.path);
        quality -= 10;

        debugPrint(
          '🔄 Compressed to quality $quality: ${(await imageFile.length() / (1024 * 1024)).toStringAsFixed(2)} MB',
        );
      }

      // Print size after compression
      final afterSize = await imageFile.length();
      debugPrint(
        '✅ Final Compressed Size: ${(afterSize / (1024 * 1024)).toStringAsFixed(2)} MB',
      );

      return XFile(imageFile.path);
    } catch (e) {
      debugPrint('❌ Error picking/compressing image: $e');
      return null;
    }
  }

  Future<List<XFile>> pickAndCompressMultipleImages({
    double maxSizeInMB = 5.0,
    int initialQuality = 95,
    int minQuality = 10,
  }) async {
    try {
      final picked = await _picker.pickMultiImage();

      if (picked.isEmpty) {
        debugPrint('❌ No images selected');
        return [];
      }

      List<XFile> compressedImages = [];

      for (var image in picked) {
        File imageFile = File(image.path);

        final beforeSize = await imageFile.length();
        debugPrint(
          '📸 Original Image Size: ${(beforeSize / (1024 * 1024)).toStringAsFixed(2)} MB',
        );

        final maxSizeInBytes = (maxSizeInMB * 1024 * 1024).toInt();
        int quality = initialQuality;

        while (await imageFile.length() > maxSizeInBytes &&
            quality > minQuality) {
          final tempDir = await getTemporaryDirectory();
          final targetPath = p.join(
            tempDir.path,
            'compressed_${DateTime.now().millisecondsSinceEpoch}.jpg',
          );

          final compressed = await FlutterImageCompress.compressAndGetFile(
            imageFile.path,
            targetPath,
            quality: quality,
          );

          if (compressed == null) break;

          // Delete the previous intermediate file if it's not the original picked file
          if (imageFile.path != image.path) {
            await FileUtilities.safeDelete(imageFile.path);
          }

          imageFile = File(compressed.path);
          quality -= 10;
        }

        final afterSize = await imageFile.length();
        debugPrint(
          '✅ Compressed Size: ${(afterSize / (1024 * 1024)).toStringAsFixed(2)} MB',
        );

        compressedImages.add(XFile(imageFile.path));
      }

      return compressedImages;
    } catch (e) {
      debugPrint('❌ Error picking/compressing images: $e');
      return [];
    }
  }

  Future<XFile?> compressImage({
    required String imagePath,
    double maxSizeInMB = 5.0,
    int initialQuality = 95,
    int minQuality = 10,
  }) async {
    try {
      File imageFile = File(imagePath);

      if (!await imageFile.exists()) {
        debugPrint('❌ Image file does not exist');
        return null;
      }

      final beforeSize = await imageFile.length();
      debugPrint(
        '📸 Original Image Size: ${(beforeSize / (1024 * 1024)).toStringAsFixed(2)} MB',
      );

      final maxSizeInBytes = (maxSizeInMB * 1024 * 1024).toInt();
      int quality = initialQuality;

      while (await imageFile.length() > maxSizeInBytes &&
          quality > minQuality) {
        final tempDir = await getTemporaryDirectory();
        final targetPath = p.join(
          tempDir.path,
          'compressed_${DateTime.now().millisecondsSinceEpoch}.jpg',
        );

        final compressed = await FlutterImageCompress.compressAndGetFile(
          imageFile.path,
          targetPath,
          quality: quality,
        );

        if (compressed == null) {
          debugPrint('⚠️ Compression failed at quality $quality');
          break;
        }

        // Delete the previous intermediate file if it's not the original file
        if (imageFile.path != imagePath) {
          await FileUtilities.safeDelete(imageFile.path);
        }

        imageFile = File(compressed.path);
        quality -= 10;
      }

      final afterSize = await imageFile.length();
      debugPrint(
        '✅ Final Compressed Size: ${(afterSize / (1024 * 1024)).toStringAsFixed(2)} MB',
      );

      return XFile(imageFile.path);
    } catch (e) {
      debugPrint('❌ Error compressing image: $e');
      return null;
    }
  }
}
