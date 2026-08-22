import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

void showImageSourceBottomSheet({
  required BuildContext context,
  required Function(ImageSource) onImageSourceSelected,
}) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (BuildContext bottomSheetContext) {
      return Container(
        height: 220.h,
        padding: EdgeInsets.all(edge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TitleText(
              text: "personalImage".tr(),
              fontSize: 16,
              color: mainBlueColor,
            ),
            SizedBox(height: edge),

            // Camera option
            _ImageSourceOption(
              icon: Icons.camera_alt,
              title: "takeImage".tr(),
              onTap: () {
                Navigator.pop(context);
                onImageSourceSelected(ImageSource.camera);
              },
            ),

            SizedBox(height: 0.4 * edge),

            // Gallery option
            _ImageSourceOption(
              icon: Icons.upload,
              title: "addImage".tr(),
              onTap: () {
                Navigator.pop(context);
                onImageSourceSelected(ImageSource.gallery);
              },
            ),
          ],
        ),
      );
    },
  );
}

class _ImageSourceOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _ImageSourceOption({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: edge * 0.5,
          vertical: 0.5 * edge,
        ),
        decoration: BoxDecoration(
          color: blue50,
          borderRadius: BorderRadius.circular(radiusInner),
        ),
        child: Row(
          children: [
            Icon(icon, size: 24, color: blue700),
            SizedBox(width: edge * 0.5),
            SubTitleText(text: title, color: blue700),
            Spacer(),
            Icon(Icons.chevron_right, size: 24, color: blue700),
          ],
        ),
      ),
    );
  }
}