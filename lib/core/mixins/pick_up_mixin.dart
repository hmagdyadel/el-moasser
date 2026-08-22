import 'dart:io' show Platform;

import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';

mixin FilePickerMixin<T extends StatefulWidget> on State<T> {
  /// Maps a file extension to the Apple Uniform Type Identifier(s) that
  /// `file_selector` needs on iOS/macOS. Unknown extensions fall back to the
  /// generic `public.data` so the type group is never empty.
  static const Map<String, List<String>> _extensionToUti = {
    'png': ['public.png'],
    'jpg': ['public.jpeg'],
    'jpeg': ['public.jpeg'],
    'gif': ['com.compuserve.gif'],
    'heic': ['public.heic'],
    'webp': ['public.webp'],
    'pdf': ['com.adobe.pdf'],
    'doc': ['com.microsoft.word.doc'],
    'docx': ['org.openxmlformats.wordprocessingml.document'],
    'xls': ['com.microsoft.excel.xls'],
    'xlsx': ['org.openxmlformats.spreadsheetml.sheet'],
    'ppt': ['com.microsoft.powerpoint.ppt'],
    'pptx': ['org.openxmlformats.presentationml.presentation'],
    'txt': ['public.plain-text'],
    'csv': ['public.comma-separated-values-text'],
    'zip': ['public.zip-archive'],
    'mp3': ['public.mp3'],
    'mp4': ['public.mpeg-4'],
    'mov': ['com.apple.quicktime-movie'],
  };

  /// Builds an [XTypeGroup] that is valid on every platform. On iOS/macOS the
  /// plugin requires `uniformTypeIdentifiers` (it ignores `extensions`), and
  /// throws if a group has neither. See `file_selector_ios`.
  XTypeGroup _buildTypeGroup(List<String> allowedExtensions) {
    final bool isApple = Platform.isIOS || Platform.isMacOS;
    if (isApple) {
      final utis = <String>{
        for (final ext in allowedExtensions)
          ...(_extensionToUti[ext.toLowerCase()] ?? const ['public.data']),
      }.toList();
      return XTypeGroup(label: 'Files', uniformTypeIdentifiers: utis);
    }
    return XTypeGroup(label: 'Files', extensions: allowedExtensions);
  }

  Future<XFile?> pickFile({
    required List<String> allowedExtensions,
  }) async {
    return openFile(
      acceptedTypeGroups: [_buildTypeGroup(allowedExtensions)],
    );
  }

  Future<List<XFile>> pickFiles({
    required List<String> allowedExtensions,
  }) async {
    return openFiles(
      acceptedTypeGroups: [_buildTypeGroup(allowedExtensions)],
    );
  }
}