import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/widgets/error_line.dart';
import '../../../../core/theming/widgets/full_screen_image_viewer.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class UserImage extends StatelessWidget {
  final XFile? profileImage;
  final String? gender;
  final Function(XFile?)? onImageSelected;
  final String? currentImageUrl;
  final Color? color;
  final VoidCallback? onCameraTapped;
  final VoidCallback? onGalleryTapped;
  final bool showError;

  const UserImage({
    super.key,
    this.profileImage,
    this.gender,
    this.color,
    this.onImageSelected,
    this.currentImageUrl,
    this.onCameraTapped,
    this.onGalleryTapped,
    this.showError = false,
  });

  @override
  Widget build(BuildContext context) {
    return _buildContent(
      context,
      imageFile: profileImage,
      userGender: gender ?? UserUtilities().userDataForActiveAccount?.gender ?? GenderTypeEnum.male.name,
      onTap: () => _openBottomSheet(context),
      showError: showError,
    );
  }

  Widget _buildContent(
    BuildContext context, {
    required XFile? imageFile,
    required String userGender,
    required VoidCallback onTap,
    required bool showError,
  }) {
    return Column(
      children: [
        Container(
          height: 132.h,
          width: 132.w,
          alignment: Alignment.center,
          child: Stack(
            children: [
              PressScale(
                onTap: () {
                  final file = imageFile != null ? File(imageFile.path) : null;
                  final fallback = SvgPicture.asset(
                    userGender.toLowerCase() == GenderTypeEnum.female.name.toLowerCase()
                        ? Assets.svgsMother
                        : Assets.svgsFather,
                    fit: BoxFit.cover,
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FullScreenImageViewer(
                        imageUrl: currentImageUrl,
                        imageFile: file,
                        heroTag: 'user_image_avatar',
                        fallbackWidget: fallback,
                      ),
                    ),
                  );
                },
                child: Container(
                  height: 132.h,
                  width: 132.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: blue100,
                    border: Border.all(color:color?? mainBlueColor, width: 3.0),
                  ),
                  child: ClipOval(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: imageFile != null
                          ? Image.file(File(imageFile.path), fit: BoxFit.cover)
                          : (currentImageUrl != null && currentImageUrl!.isNotEmpty
                              ? (currentImageUrl!.contains(".svg")
                                  ? SvgPicture.network(currentImageUrl!, fit: BoxFit.cover)
                                  : Image.network(currentImageUrl!, fit: BoxFit.cover))
                              : SvgPicture.asset(
                                  userGender.toLowerCase() == GenderTypeEnum.female.name.toLowerCase()
                                      ? Assets.svgsMother
                                      : Assets.svgsFather,
                                  fit: BoxFit.cover,
                                )),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: width.w > 500 ? 35 : 0,
                child: PressScale(
                  onTap: onTap,
                  child: CircleAvatar(
                    radius: width.w > 500 ? 25 : 22,
                    backgroundColor:color?? mainBlueColor,
                    child: SvgPicture.asset(
                      Assets.svgsPin,
                      colorFilter: const ColorFilter.mode(whiteColor, BlendMode.srcIn),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (showError) ErrorLine(text: "enter_picture".tr()),
      ],
    );
  }

  Future<void> _openBottomSheet(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      builder: (BuildContext bottomSheetContext) {
        return Container(
          height: 200.h,
          padding: EdgeInsets.all(edge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitleText(text: "personalImage".tr(), fontSize: 16, color:color?? mainBlueColor),
              SizedBox(height: edge),
              PressScale(
                onTap: () {
                  context.pop().then((onValue) async {
                    if (onCameraTapped != null) {
                      onCameraTapped!();
                    } else {
                      final picker = ImagePicker();
                      final image = await picker.pickImage(source: ImageSource.camera);
                      if (image != null) {
                        onImageSelected?.call(image);
                      }
                    }
                  });
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: edge * 0.5, vertical: 0.5 * edge),
                  margin: EdgeInsets.only(bottom: 0.4 * edge),
                  decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInner)),
                  child: Row(
                    children: [
                      Icon(Icons.camera_alt, size: 24, color: blue700),
                      SizedBox(width: edge * 0.5),
                      SubTitleText(text: "takeImage".tr(), color: blue700),
                      Spacer(),
                      Icon(Icons.chevron_right, size: 24, color: blue700),
                    ],
                  ),
                ),
              ),
              PressScale(
                onTap: () {
                  context.pop().then((onValue) async {
                    if (onGalleryTapped != null) {
                      onGalleryTapped!();
                    } else {
                      final picker = ImagePicker();
                      final image = await picker.pickImage(source: ImageSource.gallery);
                      if (image != null) {
                        onImageSelected?.call(image);
                      }
                    }
                  });
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: edge * 0.5, vertical: 0.5 * edge),
                  decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInner)),
                  child: Row(
                    children: [
                      Icon(Icons.upload, size: 24, color: blue700),
                      SizedBox(width: edge * 0.5),
                      SubTitleText(text: "addImage".tr(), color: blue700),
                      Spacer(),
                      Icon(Icons.chevron_right, size: 24, color: blue700),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
