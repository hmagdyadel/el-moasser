import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:developer' as d;

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/routing/routes.dart';
import '../../../core/services/image_picker_service.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import 'full_screen_image_viewer.dart';
import 'image_source_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

enum AvatarType { upload, created,old, male, female }

class ImageUploadWidget extends StatefulWidget {
  final Function(XFile?)? onImageSelected;
  final String? currentImage;

  /// Swaps the two preset avatars from the student illustrations to the adult
  /// ones. Set it for a parent editing their own profile; leave it off when the
  /// subject is a student — including a parent editing their child, where the
  /// signed-in user and the person being edited are not the same.
  final bool useAdultAvatars;

  const ImageUploadWidget({
    super.key,
    this.onImageSelected,
    this.currentImage,
    this.useAdultAvatars = false,
  });

  @override
  State<ImageUploadWidget> createState() => _ImageUploadWidgetState();
}

class _ImageUploadWidgetState extends State<ImageUploadWidget> {
  final ImagePickerService _imagePickerService = ImagePickerService();

  /// The preset avatars, resolved once so the preview, the thumbnail and the
  /// file actually uploaded can never disagree about which pair is in use.
  String get _maleAsset => widget.useAdultAvatars ? Assets.svgsFather : Assets.svgsMale;
  String get _femaleAsset => widget.useAdultAvatars ? Assets.svgsMother : Assets.svgsFemale;

  XFile? _uploadedFile;
  XFile? _createdFile;
  late final String? _oldPhoto = widget.currentImage;
  bool isLoadingImage = false;
  AvatarType? selectedAvatar;

  Future<void> _pickImage(ImageSource source) async {
    setState(() => isLoadingImage = true);

    final image = await _imagePickerService.pickAndCompressImage(
      source: source,
      maxSizeInMB: 5.0,
    );

    setState(() {
      isLoadingImage = false;
      if (image != null) {
        _uploadedFile = image;
        selectedAvatar = AvatarType.upload;
      }
    });

   if (image != null) {
     widget.onImageSelected?.call(image);
   }
  }

  void _showImageSourceBottomSheet() {
    showImageSourceBottomSheet(
      context: context,
      onImageSourceSelected: _pickImage,
    );
  }

  void _clearUploadedImage() {
    setState(() {
      _uploadedFile = null;
      if (selectedAvatar == AvatarType.upload) {
        selectedAvatar = null;
        widget.onImageSelected?.call(null);
      }
    });
  }

  /// Convert asset to XFile in temp directory
  Future<XFile> assetToXFile(String assetPath) async {
    final byteData = await rootBundle.load(assetPath);
    final tempDir = await getTemporaryDirectory();
    final file = File('${tempDir.path}/${assetPath.split('/').last}');
    await file.writeAsBytes(byteData.buffer.asUint8List());
    return XFile(file.path);
  }

  void _previewSelectedImage(BuildContext context) {
    if (selectedAvatar == AvatarType.upload && _uploadedFile != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => FullScreenImageViewer(
            imageFile: File(_uploadedFile!.path),
            heroTag: 'upload_avatar_preview',
          ),
        ),
      );
    } else if (selectedAvatar == AvatarType.created && _createdFile != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => FullScreenImageViewer(
            imageFile: File(_createdFile!.path),
            heroTag: 'created_avatar_preview',
          ),
        ),
      );
    } else if (selectedAvatar == AvatarType.old && _oldPhoto != null && _oldPhoto.isNotEmpty) {
      final old = _oldPhoto;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => FullScreenImageViewer(
            imageUrl: old,
            heroTag: 'old_avatar_preview',
          ),
        ),
      );
    } else if (selectedAvatar == AvatarType.female) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => FullScreenImageViewer(
            heroTag: 'female_avatar_preview',
            fallbackWidget: SvgPicture.asset(_femaleAsset, fit: BoxFit.contain),
          ),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => FullScreenImageViewer(
            heroTag: 'male_avatar_preview',
            fallbackWidget: SvgPicture.asset(_maleAsset, fit: BoxFit.contain),
          ),
        ),
      );
    }
  }

  Widget _buildActiveAvatarWidget() {
    final old = _oldPhoto;
    if (selectedAvatar == AvatarType.upload && _uploadedFile != null) {
      return Image.file(File(_uploadedFile!.path), fit: BoxFit.cover);
    } else if (selectedAvatar == AvatarType.created && _createdFile != null) {
      return SvgPicture.file(File(_createdFile!.path), fit: BoxFit.contain);
    } else if (selectedAvatar == AvatarType.old && old != null && old.isNotEmpty) {
      return old.contains(".svg")
          ? SvgPicture.network(old, fit: BoxFit.cover)
          : Image.network(old, fit: BoxFit.cover);
    } else if (selectedAvatar == AvatarType.female) {
      return SvgPicture.asset(_femaleAsset, fit: BoxFit.cover);
    } else {
      return SvgPicture.asset(_maleAsset, fit: BoxFit.cover);
    }
  }

  void _selectAvatar(AvatarType type) async {
    if (selectedAvatar == type) {
      _previewSelectedImage(context);
      return;
    }
    setState(() => selectedAvatar = type);

    XFile? fileToReturn;

    if (type == AvatarType.upload) {
      fileToReturn = _uploadedFile;
    } else if (type == AvatarType.created) {
      fileToReturn = _createdFile;
    } else if (type == AvatarType.female) {
      fileToReturn = await assetToXFile(_femaleAsset);
    } else if (type == AvatarType.male) {
      fileToReturn = await assetToXFile(_maleAsset);
    }

    d.log("fileToReturn: ${fileToReturn?.path}");
    widget.onImageSelected?.call(fileToReturn);
  }

  @override
  void initState() {
    super.initState();
    if(_oldPhoto!=null){
      _selectAvatar(AvatarType.old);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width.w,
      padding: EdgeInsets.all(edge),
      decoration: BoxDecoration(
        color: secBlueColor,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              TitleText(
                text: "personalImage".tr(),
                color: blue800,
                fontSize: 16,
              ),
              Spacer(),
              GestureDetector(
                onTap: () {
                  context.pushNamed(Routes.avatarCreatorScreen).then((onValue) async {
                    if (onValue != null && onValue is String) {
                      final file = XFile(onValue);
                      setState(() {
                        _createdFile = file;
                        selectedAvatar = AvatarType.created;
                      });
                      widget.onImageSelected?.call(_createdFile);
                    }
                  });
                },
                child: TitleText(
                  text: "create_image".tr(),
                  color: mainBlueColor,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          SizedBox(height: edge / 3),
          Center(
            child: PressScale(
              onTap: () => _previewSelectedImage(context),
              child: Container(
                width: 70.h,
                height: 70.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.all(color: mainBlueColor, width: 2.5),
                ),
                child: ClipOval(
                  child: SizedBox(
                    width: 66.h,
                    height: 66.h,
                    child: _buildActiveAvatarWidget(),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: edge / 3),
          Row(
            children: [
              // Upload Circle
              isLoadingImage
                  ? Container(
                width: 50,
                height: 50,
                alignment: Alignment.center,
                child: CircularProgressIndicator(),
              )
                  : PressScale(
                onTap: () {
                  if (_uploadedFile == null) {
                    _showImageSourceBottomSheet();
                  } else {
                    _selectAvatar(AvatarType.upload);
                  }
                },
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: selectedAvatar == AvatarType.upload
                        ? Border.all(color: mainBlueColor, width: 2)
                        : null,
                  ),
                  child: _uploadedFile != null
                      ? Stack(
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundImage: FileImage(File(_uploadedFile!.path)),
                      ),
                      Positioned(
                        top: 0,
                        right: 0,
                        child: PressScale(
                          onTap: _clearUploadedImage,
                          child: Container(
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.close,
                              size: 14,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                      : CircleAvatar(
                    radius: 25,
                    backgroundColor: mainBlueColor,
                    child: SvgPicture.asset(Assets.svgsUpload),
                  ),
                ),
              ),
              SizedBox(width: 8),

              // Created Avatar Circle (Visible if exists)
              if (_createdFile != null) ...[
                PressScale(
                  onTap: () {
                    _selectAvatar(AvatarType.created);
                  },
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: selectedAvatar == AvatarType.created
                          ? Border.all(color: mainBlueColor, width: 2)
                          : Border.all(color: Colors.white, width: 2),
                    ),
                    child:  CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.white,
                      child: ClipOval(
                        child: SvgPicture.file(
                          File(_createdFile!.path),
                          width: 45,
                          height: 45,
                          fit: BoxFit.contain,
                          alignment: Alignment.center,
                          // colorFilter: ,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8),
              ],


              // Created Avatar Circle (Visible if exists)
              if (_oldPhoto != null) ...[
                PressScale(
                  onTap: () {
                    _selectAvatar(AvatarType.old);
                  },
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: selectedAvatar == AvatarType.old
                          ? Border.all(color: mainBlueColor, width: 2)
                          : Border.all(color: Colors.white, width: 2),
                    ),
                    child:  CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.white,
                      child: ClipOval(
                        child: _oldPhoto.contains(".svg")?
                        SvgPicture.network(
                          _oldPhoto,
                          width: 45,
                          height: 45,
                          fit: BoxFit.fill,
                          alignment: Alignment.center,
                          // colorFilter: ,
                        ):
                        Image.network(
                          _oldPhoto,
                          width: 45,
                          height: 45,
                          fit: BoxFit.fill,
                          alignment: Alignment.center,
                          // colorFilter: ,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8),
              ],


              // Male Avatar
              PressScale(
                onTap: () => _selectAvatar(AvatarType.male),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: selectedAvatar == AvatarType.male
                        ? Border.all(color: mainBlueColor, width: 2)
                        : Border.all(color: Colors.white, width: 2),
                  ),
                  child: CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 5.0),
                      child: SvgPicture.asset(_maleAsset),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8),
              // Female Avatar
              PressScale(
                onTap: () => _selectAvatar(AvatarType.female),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: selectedAvatar == AvatarType.female
                        ? Border.all(color: mainBlueColor, width: 2)
                        : Border.all(color: Colors.white, width: 2),
                  ),
                  child: CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 5.0),
                      child: SvgPicture.asset(_femaleAsset),
                    ),
                  ),
                ),
              ),



            ],
          ),
        ],
      ),
    );
  }
}
