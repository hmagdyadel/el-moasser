import 'package:flutter/material.dart';

import '../../../../../core/constants/dimensions_constants.dart';
import '../../../../../core/theming/managers/color_manager.dart';
import '../../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../../core/theming/widgets/title_text.dart';

class FilterRow extends StatelessWidget {
  final String label;
  final String value;

  const FilterRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(edge * 0.9),
      margin: EdgeInsets.symmetric(horizontal: edge),
      decoration: BoxDecoration(
        color: blue50,
        borderRadius: BorderRadius.circular(radiusInput),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SubTitleText(text: label, fontSize: 14, color: blue800),
          TitleText(text: value, fontSize: 16, color: blue800),
        ],
      ),
    );
  }
}