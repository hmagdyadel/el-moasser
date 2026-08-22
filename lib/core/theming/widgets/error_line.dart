import 'package:flutter/material.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import 'title_text.dart';

class ErrorLine extends StatelessWidget {
  const ErrorLine({required this.text, super.key, this.textColor = mainRedColor});

  final Color? textColor;
  final String text;

  @override
  Widget build(BuildContext context) {
    //debugPrint("text is $text");
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: edge * 0.2,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: .start,
          children: [
            Icon(
              textColor == mainRedColor ? Icons.cancel : Icons.check_circle,
              color: textColor,
              size: 16,
            ),
            const SizedBox(
              width: 5,
            ),
            Expanded(
              child: TitleText(
                text: text,
                fontSize: 12,
                color: textColor,
                maxLine: 2,
                align: TextAlign.start,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
