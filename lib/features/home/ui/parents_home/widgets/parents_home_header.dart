import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/constants/dimensions_constants.dart';
import '../../../../../core/helpers/user_utilities.dart';
import '../../../../../core/theming/managers/color_manager.dart';
//import '../../../../../core/theming/widgets/login_bottom_sheet.dart';
import '../../../../../core/theming/widgets/full_screen_image_viewer.dart';
import '../../../../../core/theming/widgets/profile_image_widget.dart';
import '../../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import '../../../../../generated/assets.dart';
import '../../../../../core/constants/app_enums.dart';
//import '../../../../landing/ui/widgets/qr_code_dialog_box.dart';
import '../../widget/switch_account_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

Widget parentsHomeHeader(BuildContext context) {
 // final activeUser = UserUtilities().userDataForActiveAccount!;
  final displayName = UserUtilities().displayName;
  return Container(
    padding: .only(bottom: edge * 0.5),
    decoration: BoxDecoration(color: secBlueColor),
    // This tab is the only one without an AppBar, so the row has to reproduce
    // the toolbar geometry itself: SafeArea for the status bar, then
    // kToolbarHeight. Without it the header row sat ~10px below where the
    // library and profile tabs put their titles.
    child: SafeArea(
      bottom: false,
      child: ConstrainedBox(
        // minHeight rather than a fixed height: the row's tallest item is the
        // 48px profile avatar, so this settles at exactly kToolbarHeight — but
        // it can still grow instead of overflowing if the text gets taller.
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
                      heroTag: 'parents_home_avatar',
                      fallbackWidget: profileImageWidget(
                        imgUrl,
                        isMale: isMale,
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
                        UserUtilities()
                                .userDataForActiveAccount
                                ?.profileImage ??
                            "",
                        isMale: UserUtilities().userDataForActiveAccount?.gender==GenderTypeEnum.male.name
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
                      TitleText(
                        text: displayName,
                        fontSize: 20,
                        color: mainBlueColor,
                      ),
                      SizedBox(width: edge * 0.2),
                      if (!UserUtilities().isCurrentGuest)
                        SvgPicture.asset(
                          Assets.svgsSwitchAccountArrow,
                          colorFilter: ColorFilter.mode(
                            mainBlueColor,
                            BlendMode.srcIn,
                          ),
                        ),
                    ],
                  ),
                  SubTitleText(
                    text: "parent_account".tr(),
                    fontSize: 14,
                    align: TextAlign.start,
                  ),
                ],
              ),
            ),
            Spacer(),
            /*
            GestureDetector(
              onTap: () async {
                if (UserUtilities().isAuthenticated) {
                  await showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    isDismissible: false,
                    backgroundColor: Colors.transparent,
                    builder: (_) {
                      return Container(
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                        ),
                        child: const QrCodeDialogBox(),
                      );
                    },
                  );
                } else {
                  loginBottomSheet(context);
                }
              },
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: edge * 0.25),

                padding: EdgeInsets.all(10),
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: blue900.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(radius * 2),
                ),
                child: SvgPicture.asset(Assets.svgsSubscribeIcon),
              ),
            ),
*/
            SizedBox(width: edge),
          ],
        ),
      ),
    ),
  );
}
