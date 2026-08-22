import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../constants/app_enums.dart';
import '../../constants/dimensions_constants.dart';
import '../managers/color_manager.dart';

class SearchInput extends StatelessWidget {
  final double? width;
  final String? hint;
  final TextEditingController? controller;
  final bool enable;
  final bool isError;
  final Function(String)? onChanged;
  final String? Function(String?)? validator;
  final Function(String?)? onSaved;
  final List<TextInputFormatter>? inputFormatters;
  final FocusNode? focusNode;

  const SearchInput({
    super.key,
    this.width,
    this.hint,
    this.controller,
    this.enable = true,
    this.isError = false,
    this.onChanged,
    this.validator,
    this.onSaved,
    this.inputFormatters,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? ScreenUtil().screenWidth,
      alignment: Alignment.center,
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        enabled: enable,
        keyboardType: TextInputType.text,
        textInputAction: TextInputAction.search,
        onChanged: onChanged,
        onSaved: onSaved,
        validator: validator,
        inputFormatters: inputFormatters,
        cursorColor: mainBlueColor,
        style: TextStyle(color: mainBlueColor),
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          prefixIcon: Padding(
            padding: EdgeInsets.symmetric(horizontal: edge * 0.5),
            child: SvgPicture.asset(
              Assets.svgsSearch,
              colorFilter:  UserUtilities().userDataForActiveAccount?.userType== UserTypeEnum.teacher.name
                  ?  ColorFilter.mode(mainBlueColor, BlendMode.srcIn)
                  : null,
            ),
          ),

          prefixIconConstraints: const BoxConstraints(
            minWidth: 24,
            minHeight: 24,
          ),
          hintText: hint ?? 'Search...',
          hintStyle: TextStyle(
            color: blue200,
            fontSize: 16,
          ),
          filled: true,
          fillColor: blue50,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radiusInput),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radiusInput),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radiusInput),
            borderSide: BorderSide.none,
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radiusInput),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
