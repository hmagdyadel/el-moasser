import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

/// Full-screen image viewer with pinch-to-zoom and a close button.
class ChatFullscreenImage extends StatefulWidget {
  const ChatFullscreenImage({super.key, required this.imagePath});

  final String imagePath;

  static Future<void> show(BuildContext context, String imagePath) {
    return Navigator.push(
      context,
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.black,
        pageBuilder: (_, _, _) =>
            ChatFullscreenImage(imagePath: imagePath),
        transitionsBuilder: (_, animation, _, child) => FadeTransition(
          opacity: animation,
          child: child,
        ),
      ),
    );
  }

  @override
  State<ChatFullscreenImage> createState() => _ChatFullscreenImageState();
}

class _ChatFullscreenImageState extends State<ChatFullscreenImage> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.light,
    ));
  }

  @override
  void dispose() {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarBrightness: Brightness.light,
      statusBarIconBrightness: Brightness.dark,
    ));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.close_rounded,
                color: Colors.white, size: 20),
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: PressScale(
        onTap: () => Navigator.pop(context),
        child: Center(
          child: InteractiveViewer(
            minScale: 0.8,
            maxScale: 5.0,
            child: Builder(
              builder: (context) {
                final String pathOrBase64 = widget.imagePath;
                final bool isLocalFile = File(pathOrBase64).existsSync();

                if (isLocalFile) {
                  return Image.file(
                    File(pathOrBase64),
                    fit: BoxFit.contain,
                    width: double.infinity,
                    errorBuilder: (_, _, _) => const Icon(
                      Icons.broken_image_rounded,
                      color: Colors.white54,
                      size: 80,
                    ),
                  );
                } else {
                  try {
                    String cleanBase64 = pathOrBase64;
                    if (cleanBase64.contains(',')) {
                      cleanBase64 = cleanBase64.split(',').last;
                    }
                    cleanBase64 = cleanBase64.replaceAll(RegExp(r'\s+'), '');
                    final Uint8List bytes = base64Decode(cleanBase64);
                    return Image.memory(
                      bytes,
                      fit: BoxFit.contain,
                      width: double.infinity,
                      errorBuilder: (_, _, _) => const Icon(
                        Icons.broken_image_rounded,
                        color: Colors.white54,
                        size: 80,
                      ),
                    );
                  } catch (e) {
                    return const Icon(
                      Icons.broken_image_rounded,
                      color: Colors.white54,
                      size: 80,
                    );
                  }
                }
              }
            ),
          ),
        ),
      ),
    );
  }
}
