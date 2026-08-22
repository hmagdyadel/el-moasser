import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/constants/string_constants.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../complete_account/ui/widgets/invitation_widget.dart';

// ─── helpers ────────────────────────────────────────────────────────────────

String _buildShareText() {
  final referralCode = UserUtilities().userDataForActiveAccount?.referralCode ?? "";
  final storeUrl = Platform.isIOS
      ? appStoreUrl
      : Platform.isAndroid
      ? googlePlayUrl
      : appGalleryUrl;

  if (UserUtilities().isAuthenticated && referralCode.isNotEmpty) {
    return "${"sharing_app_authenticated_text".tr()} $referralCode\n\n$storeUrl";
  } else {
    return "${"sharing_app_guest_text".tr()}\n\n$storeUrl";
  }
}

Future<void> _share() async {
  await SharePlus.instance.share(
    ShareParams(title: "sharing_app".tr(), text: _buildShareText()),
  );
}

// ─── entry point ────────────────────────────────────────────────────────────

void showSharingAppDialog(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) {
      if (!UserUtilities().isAuthenticated) return const _SharingBottomSheetGuest();
      final isStudent = UserUtilities().loginData?.userData.userType == UserTypeEnum.student.name;
      return isStudent ? _SharingBottomSheet() : _SharingParentOrTeacherBottomSheet();
    },
  );
}

// ─── shared wrapper ──────────────────────────────────────────────────────────

class _SharingSheetWrapper extends StatelessWidget {
  const _SharingSheetWrapper({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius * 1.5),
          topRight: Radius.circular(radius * 1.5),
        ),
        child: Container(
          padding: EdgeInsets.all(edge),
          color: whiteColor,
          child: child,
        ),
      ),
    );
  }
}

// ─── shared referral row ─────────────────────────────────────────────────────

class _ReferralRow extends StatelessWidget {
  const _ReferralRow({this.iconColorFilter});

  final ColorFilter? iconColorFilter;

  @override
  Widget build(BuildContext context) {
    final code = UserUtilities().userDataForActiveAccount?.referralCode ?? "";
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(vertical: edge, horizontal: edge * 1.7),
            decoration: BoxDecoration(
              color: blue50,
              borderRadius: BorderRadius.circular(radiusInput),
            ),
            child: TitleText(
              text: code,
              align: TextAlign.start,
              color: blue800,
              fontSize: 18,
            ),
          ),
        ),
        SizedBox(width: edge * 0.4),
        GoButton(
          fun: () {
            Clipboard.setData(ClipboardData(text: code));
            context.showSuccessToast("copied".tr());
          },
          icon: SvgPicture.asset(
            Assets.svgsCopyIcon,
            colorFilter: iconColorFilter,
          ),
          titleKey: "",
          btColor: secBlueColor,
          textColor: mainBlueColor,
          w: 60.w,
          hi: 50.h,
        ),
      ],
    );
  }
}

// ─── sheets ──────────────────────────────────────────────────────────────────

class _SharingBottomSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _SharingSheetWrapper(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          XButton(onTap: () => context.pop()),
          SizedBox(height: edge * 0.4),
          TitleText(text: "sharing_app".tr(), color: mainBlueColor, fontSize: 24),
          SizedBox(height: edge * 0.3),
          RichText(
            text: TextSpan(
              style: DefaultTextStyle.of(context).style,
              children: [
                TextSpan(
                  text: "${"get".tr()} ",
                  style: TextStyle(fontFamily: fontName, fontSize: 16, color: blue800),
                ),
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: Container(
                    height: 30.h,
                    width: 50.w,
                    decoration: BoxDecoration(
                      color: blue100,
                      borderRadius: BorderRadius.circular(radius * 2),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(Assets.svgsCircleStar),
                        SizedBox(width: edge * 0.3),
                        SubTitleText(text: "50"),
                      ],
                    ),
                  ),
                ),
                TextSpan(
                  text: " ${"sharing_app_description".tr()} ${"sharing_app_description_two".tr()}",
                  style: TextStyle(fontFamily: fontName, fontSize: 16, color: blue800),
                ),
              ],
            ),
          ),
          SizedBox(height: edge * 1.1),
          const _ReferralRow(),
          SizedBox(height: edge * 0.9),
          GoButton(fun: _share, titleKey: "sharing_app".tr()),
          SizedBox(height: edge * 0.9),
          InvitationWidget(),
        ],
      ),
    );
  }
}

class _SharingParentOrTeacherBottomSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _SharingSheetWrapper(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          XButton(onTap: () => context.pop()),
          SizedBox(height: edge * 0.4),
          TitleText(text: "sharing_app".tr(), color: mainBlueColor, fontSize: 24),
          SizedBox(height: edge * 0.3),
          SubTitleText(
            text: "share_app_invitation_hint".tr(),
            fontSize: 18,
            color: blue800,
            align: TextAlign.start,
          ),
          SizedBox(height: edge * 1.1),
          _ReferralRow(
            iconColorFilter: ColorFilter.mode(mainBlueColor, BlendMode.srcIn),
          ),
          SizedBox(height: edge * 0.9),
          GoButton(fun: _share, titleKey: "sharing_app".tr()),
          SizedBox(height: edge),
        ],
      ),
    );
  }
}

class _SharingBottomSheetGuest extends StatelessWidget {
  const _SharingBottomSheetGuest();

  @override
  Widget build(BuildContext context) {
    return _SharingSheetWrapper(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          XButton(onTap: () => context.pop()),
          SizedBox(height: edge * 0.4),
          TitleText(text: "sharing_app".tr(), color: mainBlueColor, fontSize: 24),
          SizedBox(height: edge * 0.6),
          SubTitleText(
            text: "share_app_guest".tr(),
            fontSize: 16,
            color: blue800,
            align: TextAlign.start,
          ),
          SizedBox(height: edge * 0.6),
          GoButton(fun: _share, titleKey: "sharing_app".tr()),
          SizedBox(height: edge * 1.5),
        ],
      ),
    );
  }
}