import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/device_utilities.dart';
import 'package:flutter/material.dart';

import '../../../../core/theming/widgets/access_level_badge.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/press_scale.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../../../core/constants/app_enums.dart';
import '../../data/model/subject_list_response.dart';


class HomeSubjectCard extends StatelessWidget {
  const HomeSubjectCard({required this.item, this.onTap, super.key});

  final SubjectModel item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bool isArabic = context.locale.languageCode == 'ar';
    // The score pill reports the signed-in user's own degree on the subject.
    // A teacher never earns one, so on their library it only ever read "0/0".
    final bool isTeacher =
        UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.teacher.name;

    return PressScale(
      onTap: onTap,
      child: Container(
        padding:  EdgeInsets.all(edge*0.7),
        decoration: BoxDecoration(
          color: _hexToColor(item.colorCode ?? "ffF6F7F9"),
          borderRadius: BorderRadius.circular(radiusInput),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Align(
                    alignment:
                        isArabic ? Alignment.topRight : Alignment.topLeft,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 79),
                      child: (item.iconPath != null && item.iconPath!.isNotEmpty)
                          ? SvgPicture.network(
                              item.iconPath!,
                              fit: BoxFit.contain,
                              errorBuilder: (_, _, _) {
                                return SvgPicture.asset(Assets.svgsDefaultIcon);
                              },
                            )
                          : SvgPicture.asset(Assets.svgsDefaultIcon),
                    ),
                  ),
                ),
                AccessLevelBadge(accessLevel: item.accessLevel, padding: 6),
              ],
            ),
            const SizedBox(height: 10),
            TitleText(
              text: item.name ?? '',
              maxLine: 2,
              fontSize: 15,
              color: blue800,
              align: TextAlign.start,
            ),
            const Spacer(),
            Row(
              children: [
                if (!isTeacher)
                  Container(
                    decoration: BoxDecoration(
                      color: _hexToColor(item.secondColorCode ?? "ff999BAD"),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    alignment: Alignment.center,
                    padding: EdgeInsetsDirectional.only(
                      start: 10,
                      end: DeviceUtilities().isTablet(context) ? 6 : 4,
                      top: 4,
                      bottom: 4,
                    ),
                    child: Row(
                      children: [
                        SubTitleText(
                          text: (item.maxDegree ?? 0).toString(),
                          color: whiteColor,
                          fontSize: 16,
                        ),
                        SubTitleText(text: "/", color: whiteColor, fontSize: 14),
                        TitleText(
                          text: (item.userDegree ?? 0).toString(),
                          color: whiteColor,
                          fontSize: 16,
                        ),
                        SizedBox(width: edge * 0.2),
                        Container(
                          width: 22,
                          height: 22,
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: whiteColor,
                            borderRadius: BorderRadius.circular(keyboardRadius),
                          ),
                          child: SvgPicture.asset(
                            Assets.svgsCheck,
                            colorFilter: ColorFilter.mode(
                              _hexToColor(item.secondColorCode ?? "ff999BAD"),
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                Expanded(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minWidth: 5),
                    child: const SizedBox(),
                  ),
                ),
                Transform.rotate(
                  angle: isArabic ? 0 : 3.14,
                  child: SvgPicture.asset(Assets.svgsBigArrowLeft),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _hexToColor(String hexColor) {
    hexColor = hexColor.replaceAll('#', '');
    if (hexColor.length == 6) hexColor = 'FF$hexColor';
    return Color(int.parse(hexColor, radix: 16));
  }
}
