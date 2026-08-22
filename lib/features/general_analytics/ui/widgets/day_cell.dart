import 'package:flutter/material.dart';

import '../../../../../core/constants/dimensions_constants.dart';
import '../../../../../core/theming/widgets/title_text.dart';

class DayCell extends StatelessWidget {
  final int day;
  final Color backgroundColor;
  final Color textColor;

  const DayCell({
    super.key,
    required this.day,
    required this.backgroundColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: edge * 0.7,
        horizontal: edge * 0.2,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Center(
        child: TitleText(text: '$day', fontSize: 14, color: textColor),
      ),
    );
  }
}