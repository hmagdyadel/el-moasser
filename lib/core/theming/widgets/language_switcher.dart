import 'package:easy_localization/easy_localization.dart' as tr;
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:flutter/material.dart';

import '../managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class LanguageSwitcher extends StatelessWidget {
  final VoidCallback? onChanged;
  const LanguageSwitcher({super.key, this.onChanged});

  @override
  Widget build(BuildContext context) {
    final currentLanguage = context.locale.languageCode;
    final isArabic = currentLanguage == "ar";

    return Directionality(
      textDirection: TextDirection.rtl,
      child: PressScale(
        onTap: () async {
          final newLang = isArabic ? "en" : "ar";
          await context.setLocale(Locale(newLang));
          onChanged?.call();
        },
        child: Container(
          width: 100,
          height: 40,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: blue100,
            borderRadius: BorderRadius.circular(radius),
          ),
          child: Stack(
            children: [
              // Animated sliding selector
              AnimatedAlign(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOutCubic,
                alignment: isArabic ? Alignment.centerRight : Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: 0.5,
                  child: Container(
                    height: 32,
                    decoration: BoxDecoration(
                      color: mainBlueColor,
                      borderRadius: BorderRadius.circular(radius),

                    ),
                  ),
                ),
              ),
              // Language labels
              Row(
                children: [
                  _buildLanguageLabel("AR", !isArabic),
                  _buildLanguageLabel("EN", isArabic),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageLabel(String displayText, bool isSelected) {
    return Expanded(
      child: Center(
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: TextStyle(
            color: isSelected ? blue800 : whiteColor,
            fontSize: 16,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
          child: Text(displayText),
        ),
      ),
    );
  }
}