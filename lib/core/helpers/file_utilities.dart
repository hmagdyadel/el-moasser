import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

class FileUtilities {
  /// Clears the entire temporary directory.
  /// Useful on logout or when the app starts.
  static Future<void> clearTempDirectory() async {
    try {
      final tempDir = await getTemporaryDirectory();
      if (await tempDir.exists()) {
        final List<FileSystemEntity> entities = tempDir.listSync();
        for (final entity in entities) {
          if (entity is File) {
            await entity.delete();
          } else if (entity is Directory) {
            await entity.delete(recursive: true);
          }
        }
        debugPrint('🧹 Temporary directory cleared');
      }
    } catch (e) {
      debugPrint('⚠️ Error clearing temp directory: $e');
    }
  }

  /// Safely deletes a file if it exists.
  static Future<void> safeDelete(String? path) async {
    if (path == null || path.isEmpty) return;
    try {
      final file = File(path);
      if (await file.exists()) {
        await file.delete();
        debugPrint('🗑️ Deleted file: $path');
      }
    } catch (e) {
      debugPrint('⚠️ Error deleting file $path: $e');
    }
  }
}
