import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../data/models/chat_message.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

/// Chat bubble for image messages — tappable to open full-screen viewer.
class ChatImageBubble extends StatelessWidget {
  const ChatImageBubble({
    super.key,
    required this.message,
    required this.onTap,
  });

  final ChatMessage message;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    if (message.mediaPath == null) {
      return _Placeholder();
    }

    final String pathOrBase64 = message.mediaPath!;
    final bool isLocalFile = File(pathOrBase64).existsSync();

    Widget imageWidget;
    if (isLocalFile) {
      imageWidget = Image.file(
        File(pathOrBase64),
        width: 220.w,
        height: 220.w,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _Placeholder(),
      );
    } else {
      try {
        String cleanBase64 = pathOrBase64;
        if (cleanBase64.contains(',')) {
          cleanBase64 = cleanBase64.split(',').last;
        }
        cleanBase64 = cleanBase64.replaceAll(RegExp(r'\s+'), '');
        final Uint8List bytes = base64Decode(cleanBase64);
        imageWidget = Image.memory(
          bytes,
          width: 220.w,
          height: 220.w,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => _Placeholder(),
        );
      } catch (e) {
        imageWidget = _Placeholder();
      }
    }

    return PressScale(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radiusInput),
        child: Stack(
          children: [
            imageWidget,
            // Subtle gradient overlay to signal tappability
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.18),
                    ],
                  ),
                ),
              ),
            ),
            // Expand icon hint
            Positioned(
              bottom: 8,
              right: 8,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Icon(
                  Icons.open_in_full_rounded,
                  color: Colors.white,
                  size: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      height: 220,
      decoration: BoxDecoration(
        color: fadedBlackColor,
        borderRadius: BorderRadius.circular(radiusInput),
      ),
      child: Icon(Icons.image_not_supported_outlined,
          color: blue300, size: 40),
    );
  }
}
