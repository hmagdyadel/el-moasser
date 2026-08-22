import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../constants/dimensions_constants.dart';
import '../../helpers/device_utilities.dart';
import 'title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class InputText extends StatefulWidget {
  const InputText({
    this.title,
    this.width,
    this.controller,
    this.maxLine,
    this.enable,
    this.subTitle,
    this.borderColor,
    this.hint,
    this.radius,
    this.fillColor,
    this.prefixIcon,
    this.keyboardType = TextInputType.text,
    this.onChanged,
    this.suffixIcon,
    this.obscureText = false,
    this.isPassword = false,
    this.hasValidationSpace = true,
    this.isError = false,
    this.label,
    this.inputColor,
    this.focusNode,
    this.disableColor,
    this.errorMessage,
    this.isReadOnly = false,
    this.inputFormatters,
    this.onTap,
    this.onSubmit,
    this.maxLength,
    this.textInputAction,
    super.key,
  });

  final double? width;
  final String? title;
  final String? subTitle;
  final String? hint;
  final int? maxLength;
  final TextEditingController? controller;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final bool obscureText, isPassword, hasValidationSpace;
  final bool? enable;
  final ValueChanged<String>? onChanged;
  final Color? fillColor;
  final Color? borderColor;
  final Color? disableColor;
  final double? radius;
  final int? maxLine;
  final Color? inputColor;
  final bool? isError;
  final bool? isReadOnly;
  final FocusNode? focusNode;
  final List<TextInputFormatter>? inputFormatters;
  final VoidCallback? onTap;
  final ValueChanged<String>? onSubmit;
  final Widget? label;
  final String? errorMessage;
  final TextInputAction? textInputAction;

  @override
  State<InputText> createState() => _InputTextState();
}

class _InputTextState extends State<InputText> {
  late final FocusNode _focusNode;
  late final TextEditingController _internalController;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _internalController = widget.controller ?? TextEditingController();

    _internalController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _internalController.removeListener(_onTextChanged);

    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    if (widget.controller == null) {
      _internalController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width ?? width.w,

      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radiusInput),

      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.title != null)
            Row(
              children: [
                Expanded(
                  child: TitleText(
                    text: widget.title ?? "",
                    fontSize: 14,
                    color: blue800,
                    align: TextAlign.start,
                  ),
                ),
                if (widget.subTitle != null)
                  TitleText(text: widget.subTitle ?? "", fontSize: 15),
                if (widget.label != null) widget.label!,
              ],
            ),
          if (widget.title != null)
            SizedBox(height: edge / 4),
          TextField(
            focusNode: _focusNode,
            inputFormatters: widget.inputFormatters,
            onSubmitted:(v) {
              widget.onSubmit?.call(v);
            },
            buildCounter: (context, {required currentLength, required isFocused, maxLength}) =>
            const SizedBox.shrink(),
            onTapOutside: (value) => FocusManager.instance.primaryFocus?.unfocus(),
            textInputAction: widget.textInputAction ?? TextInputAction.next,
            keyboardType: widget.keyboardType,
            controller: _internalController,
            style: TextStyle(color: widget.inputColor ?? blue800,fontSize: _resolvedFontSize(14,context)),
            maxLines: widget.maxLine ?? 1,
            obscureText: widget.isPassword ? _securePass : widget.obscureText,
            enableInteractiveSelection: !(widget.isPassword || widget.obscureText),
            enabled: widget.enable ?? true,
            maxLength: widget.maxLength,
            onTap: widget.onTap,
            onChanged: widget.onChanged ?? (v) {},
            readOnly: widget.isReadOnly ?? false,
            textAlignVertical: TextAlignVertical.center,

            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: widget.maxLine != null ? 12 : 0,
              ),
              prefixIcon: widget.prefixIcon,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radiusInput),
                borderSide: BorderSide(
                  color: widget.borderColor ?? blue300,
                  width: 1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radiusInput),
                borderSide:  BorderSide(color: mainBlueColor, width: 1),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radiusInput),
                borderSide: BorderSide(
                  color:
                      widget.borderColor ??
                      (widget.isError! ? mainRedColor : blue300),
                  width: 1,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radiusInput),
                borderSide: BorderSide(
                  color:  widget.borderColor ?? blue300,
                  width: 1,
                ),
              ),
              hintText: widget.hint,

              hintStyle: TextStyle(
                color: blue300,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
              fillColor: widget.fillColor ??
                  ((widget.enable ?? true)
                      ? Colors.transparent
                      : widget.disableColor ?? blue100),
              filled: true,
              suffixIcon: widget.isPassword
                  ? PressScale(
                      onTap: _changeVisibility,
                      child: SizedBox(
                        height: 22,
                        width: 22,
                        child: Center(
                          child: SvgPicture.asset(
                            _securePass ? Assets.svgsCloseEye : Assets.svgsOpenEye,
                            height: 22,
                            width: 22,
                          ),
                        ),
                      ),
                    )
                  : widget.suffixIcon ?? const SizedBox.shrink(),
            ),
          ),
          // Counter and Error Row - Always show if maxLength is provided
          if (widget.maxLength != null)
            Padding(
              padding: EdgeInsets.only(top: 4, left: 4, right: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Error message - only when exists
                  //if (widget.errorMessage != null)
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: 8.w),
                      child: Text(
                        widget.errorMessage ?? "",
                        style: TextStyle(
                          color: mainRedColor,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ),
                  // Counter - always visible
                  Text(
                    '${_internalController.text.length}/${widget.maxLength}',
                    style: TextStyle(
                      color: blue300,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  double _resolvedFontSize(double fontSize,BuildContext context) {
    final base = fontSize ;

    // ScreenUtil base scaling
    double size = base.sp;

    // Small tablet boost (NOT double scaling)
    if (DeviceUtilities().isTablet(context)) {
      size *= 0.7; // 15% bigger than phone
    }

    // Safety clamp
    return size.clamp(10, 28);
  }

  bool _securePass = true;

  void _changeVisibility() {
    _securePass = !_securePass;
    setState(() {});
  }
}
