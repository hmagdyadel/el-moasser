import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/helpers/user_utilities.dart';
import '../../../../../core/theming/managers/color_manager.dart';
import '../../../../../core/constants/app_enums.dart';

class ShimmerPlaceholder extends StatelessWidget {
  final double height;
  final double width;
  final BorderRadius borderRadius;

  const ShimmerPlaceholder({
    super.key,
    required this.height,
    required this.width,
    required this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    bool isTeacher= UserUtilities().userDataForActiveAccount?.userType== UserTypeEnum.teacher.name;
    return Skeletonizer(
      enabled: true,
      effect: ShimmerEffect(
        baseColor: isTeacher? blue50 : blue100,
        highlightColor: isTeacher? blue100 : blue50,
      ),
      child: Skeleton.leaf(
        child: Container(
          height: height,
          width: width,
          decoration: BoxDecoration(borderRadius: borderRadius, color: blue100),
        ),
      ),
    );
  }
}
