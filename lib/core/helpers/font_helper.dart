import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FontHelper {
  static double resolve(BuildContext context, double size) {
    double resolved = size.sp;

    if (MediaQuery.of(context).size.shortestSide >= 600) {
      resolved *= 0.55;
    }

    return resolved.clamp(10, 28);
  }
}