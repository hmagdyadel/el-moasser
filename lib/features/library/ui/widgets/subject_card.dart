import 'package:flutter/material.dart';

import '../../../../core/theming/widgets/access_level_badge.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/press_scale.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/safe_image_widget.dart';
import '../../../../generated/assets.dart';
import '../../../../core/theming/widgets/subscribers_avatars_widget.dart';
import '../../../subjects/data/model/subject_list_response.dart';

class SubjectCard extends StatelessWidget {
  final SubjectModel item;
  final double width;
  final double height;
  final bool isTablet;
  final VoidCallback? onTap;

  final bool preferLibraryIcon;

  const SubjectCard({
    super.key,
    required this.item,
    required this.width,
    required this.height,
    required this.isTablet,
    this.preferLibraryIcon = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasSubscribers =
        item.subscribers != null && item.subscribers!.isNotEmpty;

    return PressScale(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        padding: EdgeInsets.only(top: edge * 0.5),
        decoration: BoxDecoration(
          color: hexToColor(item.colorCode ?? "ffF6F7F9"),
          borderRadius: BorderRadius.circular(radiusInput),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final totalWidth = constraints.maxWidth;
                  final imageWidth = totalWidth * 0.6;
                  final rightSectionWidth = totalWidth * 0.35;

                  final bool hasLibraryIcon = preferLibraryIcon && (item.libraryIconPath?.trim().isNotEmpty ?? false);
                  final bool hasRegularIcon = item.iconPath?.trim().isNotEmpty ?? false;
                  final String finalImageUrl = hasLibraryIcon ? item.libraryIconPath!.trim() : (hasRegularIcon ? item.iconPath!.trim() : '');

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: imageWidth,
                        height: 110.h,
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: finalImageUrl.isNotEmpty
                                  ? SafeImageWidget(
                                      imageUrl: finalImageUrl,
                                      width: imageWidth,
                                      height: 110.h,
                                      fit: BoxFit.cover,
                                    )
                                  : SvgPicture.asset(Assets.svgsDefaultIcon, fit: BoxFit.cover),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: blue100, width: 2),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Right section: subscribers or access level icon
                      SizedBox(
                        width: rightSectionWidth,
                        child: hasSubscribers
                            ? SubscribersAvatarsWidget(
                                subscribers: item.subscribers!,
                                availableWidth: rightSectionWidth,
                              )
                            : Align(
                                alignment: Alignment.topLeft,
                                child: AccessLevelBadge(
                                  accessLevel: item.accessLevel,
                                ),
                              ),
                      ),
                    ],
                  );
                },
              ),
            ),
            SizedBox(height: edge * 0.4),
            Container(
              height: 4,
              decoration: BoxDecoration(
                color: hexToColor(item.secondColorCode ?? "ff999BAD"),
              ),
            ),
            SizedBox(height: edge * 0.2),
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: edge),
                alignment: AlignmentDirectional.centerStart,
                child: TitleText(
                  text: item.name ?? '',
                  maxLine: 2,
                  fontSize: 16,
                  color: blue800,
                  align: TextAlign.start,
                ),
              ),
            ),
            //  SizedBox(height: edge * 0.2),
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: edge * 1.2),
                alignment: AlignmentDirectional.topStart,
                child: SubTitleText(
                  text: item.gradeName ?? '',
                  fontSize: 12,
                  color: blue900.withValues(alpha: 0.3),
                  align: TextAlign.start,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color hexToColor(String hexColor) {
    hexColor = hexColor.replaceAll('#', '');
    if (hexColor.length == 6) hexColor = 'FF$hexColor';
    return Color(int.parse(hexColor, radix: 16));
  }
}

// ─── Replaced SubjectIcon with SafeImageWidget ───────────────────

// Classes extracted to subscribers_avatars_widget.dart
