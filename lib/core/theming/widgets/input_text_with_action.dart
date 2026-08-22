import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../constants/dimensions_constants.dart';
import '../../helpers/device_utilities.dart';
import 'loader.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class InputTextWithAction extends StatefulWidget {
  const InputTextWithAction({
    required this.hint,
    required this.actionIcon,
    required this.onActionTap,
    this.controller,
    this.width,
    this.enable = true,
    this.borderColor,
    this.fillColor,
    this.prefixIcon,
    this.keyboardType = TextInputType.text,
    this.onChanged,
    this.inputColor,
    this.focusNode,
    this.errorMessage,
    this.isError = false,
    this.inputFormatters,
    this.maxLength,
    this.textInputAction,
    this.actionLoading = false,
    this.actionButtonColor,
    this.actionIconSize,
    super.key,
  });

  final String hint;
  final String actionIcon; // SVG asset path
  final VoidCallback onActionTap;
  final TextEditingController? controller;
  final double? width;
  final bool enable;
  final Color? borderColor;
  final Color? fillColor;
  final Widget? prefixIcon;
  final TextInputType keyboardType;
  final ValueChanged<String>? onChanged;
  final Color? inputColor;
  final FocusNode? focusNode;
  final String? errorMessage;
  final bool isError;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLength;
  final TextInputAction? textInputAction;
  final bool actionLoading;
  final Color? actionButtonColor;
  final double? actionIconSize;

  @override
  State<InputTextWithAction> createState() => _InputTextWithActionState();
}

class _InputTextWithActionState extends State<InputTextWithAction> {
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

  Widget _buildActionButton() {
    return PressScale(
      onTap: () {
        if (!widget.actionLoading && widget.enable) {
          widget.onActionTap();
        }
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: widget.enable
              ? (widget.actionButtonColor ?? mainBlueColor)
              : blue100,
          borderRadius: BorderRadius.circular(radiusInput),
        ),
        child: Center(
          child: widget.actionLoading
              ? Loader(
            size: 20.0,
            color: mainBlueColor,
          )
              : SvgPicture.asset(
            widget.actionIcon,
            height: widget.actionIconSize ?? 20.h,
            width: widget.actionIconSize ?? 20.w,
            colorFilter: const ColorFilter.mode(
              whiteColor,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width ?? width.w,
      height: 70,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radiusInput),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            focusNode: _focusNode,
            inputFormatters: widget.inputFormatters,
            buildCounter: (context,
                {required currentLength,
                  required isFocused,
                  maxLength}) =>
            const SizedBox.shrink(),
            onTapOutside: (value) =>
                FocusManager.instance.primaryFocus?.unfocus(),
            textInputAction: widget.textInputAction ?? TextInputAction.search,
            keyboardType: widget.keyboardType,
            controller: _internalController,
            style: TextStyle(
              color: widget.inputColor ?? blue800,
              fontSize: _resolvedFontSize(14, context),
            ),
            maxLines: 1,
            enabled: widget.enable,
            maxLength: widget.maxLength,
            onChanged: widget.onChanged ?? (v) {},
            textAlignVertical: TextAlignVertical.center,
            onSubmitted: (value) {
              if (!widget.actionLoading && widget.enable) {
                widget.onActionTap();
              }
            },
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 0,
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
                  color: widget.borderColor ??
                      (widget.isError ? mainRedColor : blue300),
                  width: 1,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radiusInput),
                borderSide: BorderSide(
                  color: widget.borderColor ?? blue300,
                  width: 1,
                ),
              ),
              hintText: widget.hint,
              hintStyle: TextStyle(
                color: blue300,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
              fillColor: widget.enable ? widget.fillColor??Colors.transparent : blue100,
              filled: true,
              suffixIcon: _buildActionButton(),
            ),
          ),
          // Error message
          if (widget.errorMessage != null && widget.errorMessage!.isNotEmpty)
           Expanded(child:  Padding(
             padding: EdgeInsets.only(top: 4.h, left: 12.w),
             child: Text(
               widget.errorMessage!,
               style: TextStyle(
                 color: mainRedColor,
                 fontSize: 12.sp,
                 fontWeight: FontWeight.w400,
               ),
               textAlign: TextAlign.start,
             ),
           ),)
        ],
      ),
    );
  }

  double _resolvedFontSize(double fontSize, BuildContext context) {
    final base = fontSize;

    // ScreenUtil base scaling
    double size = base.sp;

    // Small tablet boost (NOT double scaling)
    if (DeviceUtilities().isTablet(context)) {
      size *= 0.7; // 15% bigger than phone
    }

    // Safety clamp
    return size.clamp(10, 28);
  }
}