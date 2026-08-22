import 'package:flutter/material.dart';

import '../../constants/dimensions_constants.dart';
import '../managers/color_manager.dart';

class DragHandle extends StatelessWidget {
  const DragHandle({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: edge * 0.3),
      child: Center(
        child: Container(
          width: 120,
          height: 4,
          decoration: BoxDecoration(
            color: blue200,
            borderRadius: BorderRadius.circular(radiusInner),
          ),
        ),
      ),
    );
  }
}
