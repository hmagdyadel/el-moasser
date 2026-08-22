import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../constants/dimensions_constants.dart';
import 'subtitle_text.dart';
import 'title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class BottomSheetButton extends StatelessWidget {
  final String? valueText;
  final String hint;
  final String? title;
  final bool canOpen;
  final bool enable;
  final bool? border;
  final double? w;
  final VoidCallback? onTapWhenDisabled;
  final int? pointCount ;
  final Color? backgroundColor;


  const BottomSheetButton({
    required this.valueText,
    required this.hint,
    this.title,
    this.enable = true,
    this.w,
    this.pointCount,
    this.border,
    this.canOpen = true,
    this.sheetBuilder,
    this.onTapWhenDisabled,
    this.backgroundColor,
    super.key,
  });



  /// Custom sheet builder (optional), used for rebuilding sheet with bloc
  final Widget Function(BuildContext)? sheetBuilder;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: w ?? width.w,
      alignment: Alignment.center,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Row(
              children: [
                TitleText(
                  text: title ?? "",
                  fontSize: 14,
                  color: blue800,
                  align: TextAlign.start,
                ),
                SizedBox(width: 5,),
                if(pointCount!=null)
                  SubTitleText(text: "($pointCount ${"the_points".tr()})",color: mainBlueColor),
               // Spacer(),
                //label??SizedBox.shrink()
              ],
            ),
          if (title != null)
            SizedBox(
              height: edge /4,
            ),
          PressScale(
            onTap: () {
              if (canOpen) {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (context) {
                    return sheetBuilder!(context);
                  },
                );
              } else {
                // Call the callback when tapping disabled button
                onTapWhenDisabled?.call();
              }
            },
            child: Container(
              width: w ?? width.w,
              height: 50,
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: edge * 0.5),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(radiusInput),
                border: border ?? true
                    ? Border.all(color: blue300, width: 1)
                    : null,
              ),
              child: Row(
                children: [
                  if (valueText == null)
                    Expanded(
                      child: SubTitleText(
                        text: hint,
                        fontSize: 14,
                        align: TextAlign.start,
                        color: blue300,
                      ),
                    )
                  else
                    Expanded(
                      child: Text(
                        valueText!,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  Transform.rotate(angle:!(context.locale.languageCode=="ar")? 3.14:0,child: SvgPicture.asset(Assets.svgsArrowLeft),),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
