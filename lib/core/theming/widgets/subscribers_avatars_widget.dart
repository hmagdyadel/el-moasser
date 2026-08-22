import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:http/http.dart' as http;

import '../../../generated/assets.dart';
import '../../models/subscribers_model.dart';
import '../managers/color_manager.dart';

class SubscribersAvatarsWidget extends StatelessWidget {
  final List<SubscriberModel> subscribers;
  final double availableWidth;
  final double sizeScale;
  final Color? borderColor;

  const SubscribersAvatarsWidget({
    super.key,
    required this.subscribers,
    required this.availableWidth,
    this.sizeScale = 1.0,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    if (subscribers.isEmpty) return const SizedBox.shrink();

    final display = subscribers.take(3).toList();
    final effectiveBorderColor = borderColor ?? mainBlueColor;

    // Avatar size scales with available space, capped at 32
    final avatarSize = ((availableWidth * 0.55) * sizeScale).clamp(15.0, 32.0);
    final overlap = avatarSize * 0.5;
    final stackWidth = avatarSize + (overlap * (display.length - 1));

    return Align(
      alignment: Alignment.topLeft,
      child: SizedBox(
        width: stackWidth + 5,
        height: avatarSize + 4, // +4 for border padding
        child: Stack(
          children: List.generate(display.length, (index) {
            final subscriber = display[index];
            return Positioned(
              left: index * overlap,
              child: Material(
                shape: CircleBorder(side: BorderSide(color: effectiveBorderColor, width: 1)),
                color: whiteColor,
                child: Padding(
                  padding: const EdgeInsets.all(2),
                  child: ClipOval(
                    child: SizedBox(
                      width: avatarSize,
                      height: avatarSize,
                      child: _SafeAvatarImage(
                        imageUrl: subscriber.profileImage ?? '',
                        size: avatarSize,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

// ─── Safe Avatar Image (Protects against SVG parsing crashes) ───────────
class _SafeAvatarImage extends StatefulWidget {
  final String imageUrl;
  final double size;

  const _SafeAvatarImage({required this.imageUrl, required this.size});

  @override
  State<_SafeAvatarImage> createState() => _SafeAvatarImageState();
}

class _SafeAvatarImageState extends State<_SafeAvatarImage> {
  bool? _isRealSvg;
  String? _svgString;
  bool _isError = false;

  @override
  void initState() {
    super.initState();
    _loadImage();
  }

  Future<void> _loadImage() async {
    if (widget.imageUrl.isEmpty) {
      if (mounted) setState(() => _isError = true);
      return;
    }

    final url = widget.imageUrl.toLowerCase();

    // Fast path for known raster images
    if (url.endsWith('.webp') || url.endsWith('.png') || url.endsWith('.jpg') || url.endsWith('.jpeg')) {
      if (mounted) setState(() => _isRealSvg = false);
      return;
    }

    try {
      final response = await http.get(Uri.parse(widget.imageUrl));
      if (response.statusCode == 200) {
        final body = response.body;
        final trimmedBody = body.trimLeft().toLowerCase();
        
        final isHtml = trimmedBody.startsWith('<!doctype html') || trimmedBody.startsWith('<html');
        final looksLikeSvg = trimmedBody.startsWith('<svg') || (trimmedBody.startsWith('<?xml') && trimmedBody.contains('<svg'));

        if (!isHtml && looksLikeSvg) {
          if (mounted) setState(() { _isRealSvg = true; _svgString = body; });
        } else {
          if (mounted) setState(() => _isRealSvg = false);
        }
      } else {
        if (mounted) setState(() { _isError = true; _isRealSvg = false; });
      }
    } catch (_) {
      if (mounted) setState(() { _isError = true; _isRealSvg = false; });
    }
  }

  Widget _fallback() {
    return SvgPicture.asset(
      Assets.svgsMale,
      fit: BoxFit.scaleDown,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isError) return _fallback();
    if (_isRealSvg == null) return Container(color: whiteColor);

    if (_isRealSvg! && _svgString != null) {
      return Container(
        color: whiteColor,
        child: SvgPicture.string(
          _svgString!,
          fit: BoxFit.cover,
          width: widget.size,
          height: widget.size,
        ),
      );
    }

    return Container(
      color: whiteColor,
      child: CachedNetworkImage(
        imageUrl: widget.imageUrl,
        fit: BoxFit.cover,
        width: widget.size,
        height: widget.size,
        placeholder: (context, url) => SizedBox(width: widget.size, height: widget.size),
        errorWidget: (context, url, error) => _fallback(),
      ),
    );
  }
}
