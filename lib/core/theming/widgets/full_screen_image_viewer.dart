import 'dart:io';
import 'package:flutter/material.dart';
import 'safe_image_widget.dart';
import 'inner_app_bar.dart';

class FullScreenImageViewer extends StatelessWidget {
  final String? imageUrl;
  final File? imageFile;
  final String heroTag;
  final Widget? fallbackWidget;

  const FullScreenImageViewer({
    super.key,
    this.imageUrl,
    this.imageFile,
    required this.heroTag,
    this.fallbackWidget,
  }) : assert(imageUrl != null || imageFile != null || fallbackWidget != null, 'Either imageUrl, imageFile, or fallbackWidget must be provided');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: const InnerAppBar(
        backGroundColor: Colors.transparent,
        backBt: true,
      ),
      extendBodyBehindAppBar: true,
      body: Center(
        child: InteractiveViewer(
          minScale: 1.0,
          maxScale: 4.0,
          child: Hero(
            tag: heroTag,
            child: imageFile != null
                ? Image.file(
                    imageFile!,
                    fit: BoxFit.contain,
                    width: double.infinity,
                    height: double.infinity,
                  )
                : (imageUrl != null && imageUrl!.isNotEmpty
                    ? SafeImageWidget(
                        imageUrl: imageUrl!,
                        fit: BoxFit.contain,
                        width: double.infinity,
                        height: double.infinity,
                        fallbackWidget: fallbackWidget,
                      )
                    : (fallbackWidget ?? const SizedBox.shrink())),
          ),
        ),
      ),
    );
  }
}
