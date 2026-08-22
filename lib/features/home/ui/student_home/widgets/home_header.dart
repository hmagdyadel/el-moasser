import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';


import '../../../../../core/theming/widgets/login_bottom_sheet.dart';
import '../../../../../core/theming/widgets/full_screen_image_viewer.dart';
import '../../../../../core/theming/widgets/profile_image_widget.dart';
import '../../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import '../../../../../generated/assets.dart';
import '../../../../../core/constants/app_enums.dart';
//import '../../../../landing/ui/widgets/qr_code_dialog_box.dart';
import '../../../../landing/ui/widgets/qr_code_dialog_box.dart';
import '../../widget/switch_account_bottom_sheet.dart';
import 'notifications_avatar.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

Widget homeHeader(BuildContext context) {
  final activeUser = UserUtilities().userDataForActiveAccount!;

  return Container(
    padding: .only(bottom: edge * 0.5),
    decoration: BoxDecoration(color: secBlueColor),

    child: SafeArea(
      bottom: false,
      child: ConstrainedBox(

        constraints: const BoxConstraints(minHeight: kToolbarHeight),
        child: Row(
          children: [
            SizedBox(width: edge),

            PressScale(
              // Opens the picture full screen, as the teacher header does. It
              // used to open the account switcher, which the name block beside
              // it already does — so the avatar was the one place in the app
              // where a student could not look at their own picture.
              //
              // A guest has no picture to show, so their avatar stays inert.
              onTap: () {
                if (UserUtilities().isCurrentGuest) return;

                final imgUrl =
                    UserUtilities().userDataForActiveAccount?.profileImage ?? "";
                final isMale = UserUtilities().userDataForActiveAccount?.gender ==
                    GenderTypeEnum.male.name;
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FullScreenImageViewer(
                      imageUrl: imgUrl,
                      heroTag: 'student_home_avatar',
                      fallbackWidget: profileImageWidget(
                        imgUrl,
                        isMale: isMale,
                        isTeacher: false,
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
                    text: activeUser.grade?.descriptions?.getNameByContext(context) ?? '',
                    fontSize: 14,
                    align: TextAlign.start,
                  ),
                ],
              ),
            ),
            Spacer(),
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
                          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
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

            if (UserUtilities().isAuthenticated) NotificationsAvatar(),
            SizedBox(width: edge),
          ],
        ),
      ),
    ),
  );
}
