import 'package:el_moasser_app/core/helpers/font_helper.dart';
import 'package:flutter/material.dart';

import '../../constants/string_constants.dart';
import '../managers/color_manager.dart';

class SubTitleText extends StatelessWidget {
  const SubTitleText({
    required this.text,
    super.key,
    this.align,
    this.color,
    this.decoration,
    this.fontSize,
    this.scaleFont = true,
    this.textOverflow,
    this.fontFamily,
    this.fontWeight,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final String? fontFamily;
  final double? fontSize;

  /// When false, [fontSize] is used verbatim instead of being run through
  /// [FontHelper.resolve]. Needed where the layout is not portrait-phone
  /// shaped (e.g. a fullscreen landscape video overlay), because `.sp` scales
  /// off width and inflates small sizes there.
  final bool scaleFont;
  final TextAlign? align;
  final TextDecoration? decoration;
  final TextOverflow? textOverflow;
  final FontWeight? fontWeight;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLines,
      softWrap: true,
      overflow: textOverflow ?? TextOverflow.visible,
      textAlign: align ?? TextAlign.center,
      style: TextStyle(
        color: color ?? blue800,
        fontWeight: fontWeight ?? FontWeight.w400,
        fontSize: scaleFont
            ? FontHelper.resolve(context, fontSize ?? 16)
            : (fontSize ?? 16),
        fontFamily: fontFamily ?? fontName,
        decoration: decoration ?? TextDecoration.none,
        decorationColor: color,

      ),
    );
  }
}
