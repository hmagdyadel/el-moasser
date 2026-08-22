import 'package:flutter/material.dart';

import '../../constants/string_constants.dart';
import '../../helpers/font_helper.dart';
import '../managers/color_manager.dart';

class TitleText extends StatelessWidget {
  const TitleText({
    required this.text,
    super.key,
    this.align,
    this.decoration,
    this.color,
    this.fontSize,
    this.fontFamily,
    this.fontWeight,
    this.maxLine,
    this.overflow,
    this.height,
  });

  final String text;
  final Color? color;
  final String? fontFamily;
  final FontWeight? fontWeight;
  final double? fontSize;
  final TextAlign? align;
  final TextDecoration? decoration;
  final TextOverflow? overflow;
  final int? maxLine;
  final double? height;

  // bool _isTablet(BuildContext context) {
  //   return MediaQuery.of(context).size.shortestSide >= 600;
  // }



  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLine ?? 1,
      textAlign: align ?? TextAlign.center,
      overflow: TextOverflow.ellipsis,

      style: TextStyle(
        color: color ?? blue400,
        fontWeight: fontWeight ?? FontWeight.w700,
        fontSize: FontHelper.resolve(context, fontSize ?? 22),
        fontFamily: fontFamily ?? fontName,
        decoration: decoration ?? TextDecoration.none,
        decorationColor:color?? mainBlueColor,

        overflow: overflow,
        height:
        height ?? ((maxLine != null && maxLine! > 1) ? 1.3 : 1.0),
      ),

    );
  }
}
