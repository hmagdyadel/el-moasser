import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';




class CustomCheckBox extends StatelessWidget {
  final bool isChecked;
  final ValueChanged<bool> onChanged;
  final Color? color;

  /// When true, renders an indeterminate (partially-selected) state with a
  /// dash instead of a check. Takes priority over [isChecked] visually.
  final bool isIndeterminate;

  /// Visual size of the box (also scales the inner check/dash).
  final double size;

  /// Renders as a radio — a circle with a dot — for choices where only one of
  /// the group can be picked. Selection behaviour is the caller's to enforce;
  /// this only changes how the control looks.
  final bool isRadio;

  const CustomCheckBox(
      {super.key,
      required this.isChecked,
      required this.onChanged,
      this.color,
      this.isIndeterminate = false,
      this.isRadio = false,
      this.size = 24});

  @override
  Widget build(BuildContext context) {
    final filled = isChecked || isIndeterminate;
    return PressScale(
      onTap: () {
        onChanged(!isChecked);
      },
      child: AnimatedContainer(
        width: size,
        height: size,
        duration: const Duration(milliseconds: 100),
        decoration: ShapeDecoration(
          color: filled ? color ?? mainBlueColor : whiteColor,
          shape: isRadio
              ? CircleBorder(
                  side: BorderSide(
                      color: filled ? Colors.transparent : blue400, width: 1.5),
                )
              : RoundedRectangleBorder(
                  side: BorderSide(
                      color: filled ? Colors.transparent : blue400, width: 1.5),
                  borderRadius: BorderRadius.circular(8 * size / 24),
                ),
        ),
        child: Padding(
          padding: EdgeInsets.all(2 * size / 24),
          child: isRadio
              ? (isChecked
                  ? Center(
                      child: Container(
                        width: size * 0.35,
                        height: size * 0.35,
                        decoration: const BoxDecoration(
                          color: whiteColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  : const SizedBox.shrink())
              : isIndeterminate
              ? Center(
                  child: Container(
                    width: size * 0.45,
                    height: 2,
                    decoration: BoxDecoration(
                      color: whiteColor,
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                )
              : isChecked
                  ? SvgPicture.asset(
                      Assets.svgsCheck,
                      colorFilter: .mode(whiteColor, .srcIn),
                    )
                  : const SizedBox.shrink(),
        ),
      ),
    );
  }
}