import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/dimensions_constants.dart';
import '../../../../../core/theming/managers/color_manager.dart';
import '../../../../../core/theming/widgets/drag_handle.dart';
import '../../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class TermsBottomSheet extends StatelessWidget {
  final List<String> terms;

  const TermsBottomSheet({
    super.key,
    required this.terms,
  });

  // Helper to determine if this is a translation key or actual text
  bool _isTranslationKey(String text) {
    return text == "first_term" ||
        text == "second_term" ||
        text == "extendable";
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.4,
      minChildSize: 0.3,
      maxChildSize: 0.7,
      expand: false,
      builder: (context, scrollController) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: edge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: edge * 0.2),
              const DragHandle(),
              SizedBox(height: edge * 0.6),
              TitleText(text: "choose_your_term".tr(), color: mainBlueColor),
              SizedBox(height: edge * 0.6),
              Expanded(
                child: ListView.separated(
                  controller: scrollController,
                  itemCount: terms.length,
                  separatorBuilder: (context, index) =>
                      SizedBox(height: edge * 0.4),
                  itemBuilder: (context, index) {
                    final termKey = terms[index];
                    final termIndex = index + 1; // API expects 1-based index

                    return PressScale(
                      onTap: () {
                        Navigator.pop(context, termIndex);
                      },
                      child: Container(
                        padding: EdgeInsets.all(edge * 0.8),
                        decoration: BoxDecoration(
                          color: blue50,
                          borderRadius: BorderRadius.circular(radiusInput),
                        ),
                        child: Row(
                          children: [
                            SubTitleText(
                              text: _isTranslationKey(termKey)
                                  ? termKey.tr()
                                  : termKey,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: edge * 0.4),
            ],
          ),
        );
      },
    );
  }
}