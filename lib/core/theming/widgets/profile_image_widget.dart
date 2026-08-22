import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:http/http.dart' as http;

import '../../constants/app_enums.dart';
import '../../../generated/assets.dart';
import '../../helpers/user_utilities.dart';
import '../managers/color_manager.dart';

/// [isTeacher] overrides which default avatar is shown when there is no image:
/// when null (default) it follows the currently logged-in user's type; pass
/// `false` to force the student default even while a teacher is logged in
/// (e.g. showing a student's avatar inside teacher-course screens).
///
/// [isMale] may be null when the gender genuinely isn't known — see
/// [_fallbackWidget].
Widget profileImageWidget(String imageUrl, {Alignment alignment = Alignment.center,required bool? isMale, bool? isTeacher}) {
  if (imageUrl.isEmpty) {
    return _fallbackWidget(alignment,isMale, isTeacher: isTeacher);
  }

  return _SmartNetworkImage(imageUrl: imageUrl, alignment: alignment,isMale: isMale, isTeacher: isTeacher,);
}

/// A null [isMale] means the gender is genuinely unknown — the API leaves
/// creatorGender/distributorGender null on most rows — so neither illustration
/// is a safe guess. Those get a neutral silhouette rather than everyone
/// silently rendering as male. Callers that do know the gender are unaffected.
Widget _fallbackWidget(Alignment alignment, bool? isMale, {bool? isTeacher}) {
  final bool teacher = isTeacher ??
      (UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.teacher.name);

  if (isMale == null) {
    return Container(
      color: whiteColor,
      alignment: alignment,
      // contain + inset: person.svg is an outline that reaches the edge of its
      // viewBox, so BoxFit.cover would clip the shoulders inside a ClipOval.
      padding: const EdgeInsets.all(2),
      child: SvgPicture.asset(
        Assets.svgsPerson,
        fit: BoxFit.contain,
        width: double.infinity,
        height: double.infinity,
      ),
    );
  }

  return Container(
    color: whiteColor,
    alignment: alignment,
    child: SvgPicture.asset(
      isMale
          ? (teacher ? Assets.svgsFather : Assets.svgsMale)
          : (teacher ? Assets.svgsMother : Assets.svgsFemale),
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
    ),
  );
}

class _SmartNetworkImage extends StatefulWidget {
  final String imageUrl;
  final Alignment alignment;

  /// Null when unknown; forwarded as-is so the error/empty fallbacks pick the
  /// neutral avatar rather than guessing.
  final bool? isMale;
  final bool? isTeacher;

  const _SmartNetworkImage({required this.imageUrl, required this.alignment,required this.isMale, this.isTeacher});

  @override
  State<_SmartNetworkImage> createState() => _SmartNetworkImageState();
}

class _SmartNetworkImageState extends State<_SmartNetworkImage> {
  bool? _isRealSvg;
  String? _svgString;
  bool _isError = false;

  @override
  void initState() {
    super.initState();
    _loadImage();
  }

  @override
  void didUpdateWidget(covariant _SmartNetworkImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imageUrl == widget.imageUrl) return;

    // The image is resolved once in initState, but Flutter keeps this State
    // when the parent rebuilds with a different url — so the previously decoded
    // svg, and the verdict about whether the url even is one, kept rendering
    // after the user changed their picture. It only corrected itself once the
    // screen was torn down and rebuilt, which is why leaving for another tab
    // and coming back "fixed" it.
    setState(() {
      _isRealSvg = null;
      _svgString = null;
      _isError = false;
    });
    _loadImage();
  }

  Future<void> _loadImage() async {
    final url = widget.imageUrl.toLowerCase();

    // Fast path for known raster images
    if (url.endsWith('.webp') || url.endsWith('.png') || url.endsWith('.jpg') || url.endsWith('.jpeg')) {
      if (mounted) {
        setState(() {
          _isRealSvg = false;
        });
      }
      return;
    }

    try {
      final response = await http.get(Uri.parse(widget.imageUrl));
      
      if (response.statusCode == 200) {
        final body = response.body;
        final trimmedBody = body.trimLeft().toLowerCase();
        
        // Protect against HTML error pages masquerading as SVGs
        final isHtml = trimmedBody.startsWith('<!doctype html') || trimmedBody.startsWith('<html');
        final looksLikeSvg = trimmedBody.startsWith('<svg') || (trimmedBody.startsWith('<?xml') && trimmedBody.contains('<svg'));

        if (!isHtml && looksLikeSvg) {
          if (mounted) {
            setState(() {
              _isRealSvg = true;
              _svgString = body;
            });
          }
        } else {
          // Not an SVG (or it's an error page), fallback to raster image rendering
          if (mounted) {
            setState(() {
              _isRealSvg = false;
            });
          }
        }
      } else {
        // HTTP error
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

  @override
  Widget build(BuildContext context) {
    if (_isError) {
      return _fallbackWidget(widget.alignment, widget.isMale, isTeacher: widget.isTeacher);
    }

    if (_isRealSvg == null) {
      return Container(color: whiteColor);
    }

    if (_isRealSvg! && _svgString != null) {
      return Container(
        color: whiteColor,
        child: SvgPicture.string(
          _svgString!,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
          alignment: widget.alignment,
        ),
      );
    }

    return Container(
      color: whiteColor,
      child: CachedNetworkImage(
        imageUrl: widget.imageUrl,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        alignment: widget.alignment,
        errorWidget: (_, _, _) => _fallbackWidget(widget.alignment, widget.isMale, isTeacher: widget.isTeacher),
      ),
    );
  }
}