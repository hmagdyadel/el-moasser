import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class AndroidLikeSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const AndroidLikeSwitch({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: () => onChanged(!value),
      child: SizedBox(
        width: 60,
        height: 50,

        child: Directionality(
          textDirection:context.locale.languageCode=='ar'?
              .rtl:
              .ltr,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Track
              Container(
                width: 60,
                height: 25,
                decoration: BoxDecoration(color: blue100, borderRadius: BorderRadius.circular(30)),
              ),

              // Thumb
              AnimatedAlign(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                alignment: !value
                    ? .centerStart // ✅ ON → right
                    : .centerEnd, // ✅ OFF → left
                child: Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(color: value ? mainBlueColor : blue700, borderRadius: BorderRadius.circular(50)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
