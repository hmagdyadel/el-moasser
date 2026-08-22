import 'dart:convert';
import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:http/http.dart' as http;
import 'package:skeletonizer/skeletonizer.dart';
import '../../helpers/user_utilities.dart';
import '../managers/color_manager.dart';
import '../../constants/app_enums.dart';

class SafeImageWidget extends StatefulWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget? fallbackWidget;

  const SafeImageWidget({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallbackWidget,
  });

  static final Map<String, String> _svgCache = {};
  static final Map<String, bool> _rasterCache = {};
  static final Map<String, Uint8List> _base64Cache = {};

  static bool isCached(String url) => _svgCache.containsKey(url) || _rasterCache.containsKey(url) || _base64Cache.containsKey(url);

  /// Attachments are not always images — assignments and their solutions may be
  /// uploaded as PDFs. Such a URL has no fast path, so it would otherwise be
  /// downloaded in full only to be handed to the platform decoder, which fails
  /// with "Failed to create image decoder". Callers that can render a document
  /// properly should check first; this is the backstop for the ones that can't.
  static bool _isNonImage(String url) {
    final path = (Uri.tryParse(url)?.path ?? url).toLowerCase();
    return path.endsWith('.pdf') ||
        path.endsWith('.doc') ||
        path.endsWith('.docx') ||
        path.endsWith('.xls') ||
        path.endsWith('.xlsx') ||
        path.endsWith('.ppt') ||
        path.endsWith('.pptx');
  }

  static Future<void> preload(String url) async {
    if (url.isEmpty || isCached(url) || _isNonImage(url.trim())) return;
    try {
      final response = await http.get(Uri.parse(url.trim()));
      if (response.statusCode == 200) {
        final body = response.body;
        final trimmedBody = body.trimLeft().toLowerCase();
        final isHtml = trimmedBody.startsWith('<!doctype html') || trimmedBody.startsWith('<html');
        final looksLikeSvg = trimmedBody.startsWith('<svg') || (trimmedBody.startsWith('<?xml') && trimmedBody.contains('<svg'));
        if (!isHtml && looksLikeSvg) {
          final base64Match = RegExp(r'(?:xlink:)?href="data:image/(?:png|jpeg|jpg|gif);base64,([^"]+)"').firstMatch(body);
          if (base64Match != null) {
            _base64Cache[url] = base64Decode(base64Match.group(1)!);
          } else {
            _svgCache[url] = body;
          }
        } else {
          _rasterCache[url] = true;
        }
      }
    } catch (_) {}
  }

  @override
  State<SafeImageWidget> createState() => _SafeImageWidgetState();
}

class _SafeImageWidgetState extends State<SafeImageWidget> {
  bool? _isRealSvg;
  String? _svgString;
  Uint8List? _base64Bytes;
  bool _isError = false;
  @override
  void initState() {


    super.initState();
    if (!_checkCache()) {
      _loadImage();
    }
  }

  bool _checkCache() {
    final cleanUrl = widget.imageUrl.trim();
    if (SafeImageWidget._base64Cache.containsKey(cleanUrl)) {
      _isRealSvg = false;
      _base64Bytes = SafeImageWidget._base64Cache[cleanUrl];
      return true;
    }
    if (SafeImageWidget._svgCache.containsKey(cleanUrl)) {
      _isRealSvg = true;
      _svgString = SafeImageWidget._svgCache[cleanUrl];
      return true;
    }
    if (SafeImageWidget._rasterCache.containsKey(cleanUrl)) {
      _isRealSvg = false;
      return true;
    }
    return false;
  }

  @override
  void didUpdateWidget(covariant SafeImageWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imageUrl != widget.imageUrl) {
      _isRealSvg = null;
      _svgString = null;
      _base64Bytes = null;
      _isError = false;
      if (!_checkCache()) {
        _loadImage();
      }
    }
  }

  Future<void> _loadImage() async {
    if (widget.imageUrl.isEmpty) {
      if (mounted) setState(() => _isError = true);
      return;
    }

    final cleanUrl = widget.imageUrl.trim();
    final url = cleanUrl.toLowerCase();

    // A document can never be decoded as an image — show the fallback instead
    // of downloading it and failing in the platform decoder.
    if (SafeImageWidget._isNonImage(cleanUrl)) {
      if (mounted) {
        setState(() {
          _isError = true;
          _isRealSvg = false;
        });
      }
      return;
    }

    // Fast path for known raster images
    if (url.endsWith('.webp') ||
        url.endsWith('.png') ||
        url.endsWith('.jpg') ||
        url.endsWith('.jpeg')) {
      if (mounted) setState(() => _isRealSvg = false);
      return;
    }

    try {
      final response = await http.get(Uri.parse(cleanUrl));
      if (response.statusCode == 200) {
        final body = response.body;
        final trimmedBody = body.trimLeft().toLowerCase();

        final isHtml =
            trimmedBody.startsWith('<!doctype html') ||
            trimmedBody.startsWith('<html');
        final looksLikeSvg =
            trimmedBody.startsWith('<svg') ||
            (trimmedBody.startsWith('<?xml') && trimmedBody.contains('<svg'));

        if (!isHtml && looksLikeSvg) {
          final base64Match = RegExp(r'(?:xlink:)?href="data:image/(?:png|jpeg|jpg|gif);base64,([^"]+)"').firstMatch(body);
          if (base64Match != null) {
            final bytes = base64Decode(base64Match.group(1)!);
            SafeImageWidget._base64Cache[cleanUrl] = bytes;
            if (mounted) {
              setState(() {
                _isRealSvg = false;
                _base64Bytes = bytes;
              });
            }
          } else {
            SafeImageWidget._svgCache[cleanUrl] = body;
            if (mounted) {
              setState(() {
                _isRealSvg = true;
                _svgString = body;
              });
            }
          }
        } else {
          SafeImageWidget._rasterCache[cleanUrl] = true;
          if (mounted) setState(() => _isRealSvg = false);
        }
      } else {
        if (mounted) {
          setState(() {
            _isError = true;
            _isRealSvg = false;
          });
        }
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _isError = true;
          _isRealSvg = false;
        });
      }
    }
  }

  Widget _fallback() {
    if (widget.fallbackWidget != null) return widget.fallbackWidget!;
    return SizedBox(width: widget.width, height: widget.height);
  }

  Widget _loadingWidget() {
    bool isTeacher =
        UserUtilities().userDataForActiveAccount?.userType ==
        UserTypeEnum.teacher.name;
    return Skeletonizer(
      enabled: true,
      effect: ShimmerEffect(
        baseColor: isTeacher ? blue50 : blue100,
        highlightColor: isTeacher ? blue100 : blue50,
      ),
      child: Skeleton.leaf(
        child:
            widget.fallbackWidget ??
            Container(
              width: widget.width,
              height: widget.height,
              color: blue100,
            ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    if (_isError) return _fallback();
    if (_isRealSvg == null) return _loadingWidget(); // Loading state

    if (_isRealSvg! && _svgString != null) {
      return SvgPicture.string(
        _svgString!,
        fit: widget.fit,
        width: widget.width,
        height: widget.height,
      );
    }

    if (!_isRealSvg! && _base64Bytes != null) {
      return Image.memory(
        _base64Bytes!,
        fit: widget.fit,
        width: widget.width,
        height: widget.height,
      );
    }

    return CachedNetworkImage(
      imageUrl: widget.imageUrl.trim(),
      fit: widget.fit,
      width: widget.width,
      height: widget.height,
      placeholder: (context, url) => _loadingWidget(),
      errorWidget: (context, url, error) => _fallback(),
    );
  }
}
