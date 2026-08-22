import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/theming/widgets/full_screen_image_viewer.dart';
import '../../../../../core/theming/widgets/profile_image_widget.dart';
import '../../../../../core/theming/widgets/qr_scanner.dart';
import '../../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import '../../../../../generated/assets.dart';
import '../../../../../core/constants/app_enums.dart';
import '../../student_home/widgets/notifications_avatar.dart';
import '../../widget/switch_account_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

Widget teacherHomeHeader(BuildContext context) {
  return Container(
    padding: .only(bottom: edge * 0.5),
    decoration: BoxDecoration(color: aiColor.withValues(alpha: 0.25)),

    child: SafeArea(
      bottom: false,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: kToolbarHeight),
        child: Row(
          children: [
            SizedBox(width: edge),

            PressScale(
              onTap: () {
                final imgUrl = UserUtilities().userDataForActiveAccount?.profileImage ?? "";
                final isMale = UserUtilities().userDataForActiveAccount?.gender == GenderTypeEnum.male.name;
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FullScreenImageViewer(
                      imageUrl: imgUrl,
                      heroTag: 'teacher_home_avatar',
                      fallbackWidget: profileImageWidget(
                        imgUrl,
                        isMale: isMale,
                        isTeacher: true,
                      ),
                    ),
                  ),
                );
              },
              child: Material(
                shape: const CircleBorder(),
                color: mainBlueColor, // BORDER COLOR
                child: Padding(
                  padding: const EdgeInsets.all(2), // BORDER WIDTH
                  child: ClipOval(
                    child: SizedBox(
                      width: 44,
                      height: 44,
                      child: profileImageWidget(
                        UserUtilities().userDataForActiveAccount?.profileImage ?? "",
                        isMale: UserUtilities().userDataForActiveAccount?.gender == GenderTypeEnum.male.name,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: edge * 0.3),
            PressScale(
              // Opaque so the whole account block opens the switcher — the
              // default defers to the child, which left the gaps around the
              // name and arrow dead to taps.
              behavior: HitTestBehavior.opaque,
              onTap: () {
                if (!UserUtilities().isCurrentGuest) {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    builder: (context) => SwitchAccountBottomSheet(),
                  );
                }
              },
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Row(
                    children: [
                      TitleText(text: UserUtilities().displayName, fontSize: 20, color: mainBlueColor),
                      SizedBox(width: edge * 0.2),
                      if (!UserUtilities().isCurrentGuest)
                        SvgPicture.asset(
                          Assets.svgsSwitchAccountArrow,
                          colorFilter: ColorFilter.mode(mainBlueColor, BlendMode.srcIn),
                        ),
                    ],
                  ),
                  SubTitleText(
                    text: UserUtilities().loginData?.userData.gender == "male"
                        ? 'teacher_account'.tr()
                        : "f_teacher_".tr(),
                    fontSize: 14,
                    align: TextAlign.start,
                  ),
                ],
              ),
            ),
            Spacer(),
            QrScanner(),

            if (UserUtilities().isAuthenticated) NotificationsAvatar(),
            SizedBox(width: edge),
          ],
        ),
      ),
    ),
  );
}
