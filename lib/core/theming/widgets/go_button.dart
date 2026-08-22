import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../constants/dimensions_constants.dart';
import '../managers/color_manager.dart';
import 'loader.dart';
import 'title_text.dart';

class GoButton extends StatefulWidget {
  const GoButton({
    required this.fun,
    required this.titleKey,
    this.w,
    this.fontWeight,
    this.icon,
    this.alignment,
    this.loaderColor,
    this.vertical,
    this.curvy,
    this.gradient = false,
    this.fontSize,
    this.loading = false,
    this.hi,
    this.btColor,
    this.disableColor,
    this.borderColor,
    this.textColor,
    this.enable = true,
    this.scale = 0.94,
    this.animationDuration = const Duration(milliseconds: 180),
    this.animationCurve = Curves.easeOutBack,
    super.key,
  });

  final Alignment? alignment;
  final Function? fun;
  final double? w;
  final double? hi;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double? curvy;
  final String titleKey;
  final Color? btColor;
  final Color? disableColor;
  final Color? borderColor;
  final Color? textColor;
  final bool loading;
  final Color? loaderColor;
  final bool enable;
  final bool? vertical;
  final bool gradient;
  final Widget? icon;

  // Zoom animation properties
  final double scale;
  final Duration animationDuration;
  final Curve animationCurve;

  factory GoButton.imageOnly({
    required Function? fun,
    required Widget image,
    double? w,
    double? hi,
    Color? btColor,
    bool loading = false,
    bool enable = true,
  }) {
    return GoButton(
      fun: fun,
      titleKey: "",
      w: w,
      hi: hi,
      btColor: btColor,
      loading: loading,
      enable: enable,
      icon: image,
    );
  }

  @override
  State<GoButton> createState() => _GoButtonState();
}

class _GoButtonState extends State<GoButton> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) {
      setState(() => _pressed = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) {
        if (widget.enable && !widget.loading) {
          _setPressed(true);
        }
      },
      onTapUp: (_) => _setPressed(false),
      onTapCancel: () => _setPressed(false),
      onTap: () {
        if (widget.enable && !widget.loading && widget.fun != null) {
          widget.fun!();
        }
      },
      child: AnimatedScale(
        scale: _pressed ? widget.scale : 1.0,
        duration: widget.animationDuration,
        curve: widget.animationCurve,
        child: Container(
          height: widget.hi ?? 55,
          width: widget.w ?? width.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: widget.enable
                ? (widget.btColor ?? mainBlueColor)
                : (widget.disableColor ?? blue100),
            borderRadius: BorderRadius.circular(radiusInput),
          ),
          child: widget.loading
              ? Loader(size: 45.0, color: widget.loaderColor)
              : (widget.vertical ?? false)
              ? Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              widget.icon ?? const SizedBox.shrink(),
              if (widget.icon != null)
                const SizedBox(height: 5),
              TitleText(
                text: widget.titleKey,
                color: widget.textColor ?? whiteColor,
                fontSize: widget.fontSize ?? 16,
              ),
            ],
          )
              : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.titleKey.isNotEmpty)
                Flexible(
                  child: TitleText(
                    text: widget.titleKey,
                    color: widget.textColor ?? whiteColor,
                    fontSize: widget.fontSize ?? 16,
                    fontWeight: widget.fontWeight,
                  ),
                ),
              if (widget.titleKey.isNotEmpty &&
                  widget.icon != null)
                const SizedBox(width: 4),
              if (widget.icon != null) widget.icon!,
            ],
          ),
        ),
      ),
    );
  }
}