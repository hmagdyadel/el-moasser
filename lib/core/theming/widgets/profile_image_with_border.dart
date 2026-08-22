import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../managers/color_manager.dart';
import '../../../generated/assets.dart';
import '../../constants/app_enums.dart';

class ProfileImageWithBorder extends StatelessWidget {
  final String imageUrl;
  final String? gender;
  final String? userType;

  const ProfileImageWithBorder({super.key, required this.imageUrl, this.gender, this.userType});

  String _getFallbackAsset() {
    final isMale = gender == 'male';
    final isTeacher = userType == UserTypeEnum.teacher.name;
    
    if (isTeacher) {
      return isMale ? Assets.svgsFather : Assets.svgsMother;
    } else {
      return isMale ? Assets.svgsMale : Assets.svgsFemale;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSvg = imageUrl.toLowerCase().endsWith('.svg');

    return Container(
      padding: const EdgeInsets.all(2), // border width
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: mainBlueColor, width: 2),
      ),
      child: ClipOval(
        child: Container(
          color: whiteColor,
          child: isSvg
              ? SvgPicture.network(
            imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => SvgPicture.asset(_getFallbackAsset()),
          )
              : Image.network(
            imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => SvgPicture.asset(_getFallbackAsset()),
          ),
        ),
      ),
    );
  }
}