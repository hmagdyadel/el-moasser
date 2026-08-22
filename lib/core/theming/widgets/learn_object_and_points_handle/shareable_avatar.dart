import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../generated/assets.dart';

Widget buildAvatarContent({required String? imageUrl, required double size}) {
  final url = imageUrl ?? '';

  if (url.isEmpty) {
    return SvgPicture.asset(
      Assets.svgsMale,
      fit: BoxFit.cover,
      width: size,
      height: size,
    );
  }

  final bool isSvg = url.toLowerCase().endsWith('.svg');

  if (isSvg) {
    return SvgPicture.network(
      url,
      fit: BoxFit.cover,
      width: size,
      height: size,
    );
  }

  return Image(
    image: NetworkImage(url),
    fit: BoxFit.cover,
    width: size,
    height: size,
  );
}
