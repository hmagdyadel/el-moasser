import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../generated/assets.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class TechnicalSupportNestedTitleWidget extends StatefulWidget {
  const TechnicalSupportNestedTitleWidget({
    required this.titleSpan,
    required this.subtitleSpan,
    this.type,
    super.key,
  });

  final TextSpan titleSpan;
  final TextSpan subtitleSpan;
  final String? type;

  @override
  State<TechnicalSupportNestedTitleWidget> createState() =>
      _TechnicalSupportNestedTitleWidgetState();
}

class _TechnicalSupportNestedTitleWidgetState
    extends State<TechnicalSupportNestedTitleWidget> with TickerProviderStateMixin {
  bool isOpen = false;

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: () {
        setState(() {
          isOpen = !isOpen;
        });
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: edge),
            decoration: BoxDecoration(
              color: blue50,
              borderRadius: BorderRadius.circular(radiusInput),
            ),
            child: Row(
              children: [
                SizedBox(width: edge * 1.25),
                SizedBox(
                  width: 20,
                  child: isOpen
                      ? SvgPicture.asset(Assets.svgsArrowLeft)
                      : Transform.rotate(
                    angle: !(context.locale.languageCode == "ar") ? 3.14 : 0,
                    child: SvgPicture.asset(Assets.svgsArrowLeft),
                  ),
                ),
                SizedBox(width: edge),
                Expanded(
                  child: RichText(
                    textAlign: TextAlign.start,
                    text: widget.titleSpan,
                  ),
                ),
                SizedBox(width: edge * 1.25),
              ],
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: isOpen
                ? Padding(
              padding: EdgeInsets.symmetric(
                vertical: 0.5 * edge,
                horizontal: 0.4 * edge,
              ),
              child: RichText(
                textAlign: TextAlign.start,
                text: widget.subtitleSpan,
              ),
            )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}