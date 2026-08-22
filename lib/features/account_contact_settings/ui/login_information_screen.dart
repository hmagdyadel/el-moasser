import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/helpers/user_utilities.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/inner_app_bar.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import '../../account_contact_settings/data/enums/flow_type.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class LoginInformationScreen extends StatelessWidget {
  const LoginInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isAr = context.locale.languageCode == "ar";
    final user = UserUtilities().userDataForActiveAccount;

    return Scaffold(
      appBar: InnerAppBar(
        title: "login_information".tr(),
        backGroundColor: whiteColor,
        backBt: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(edge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SubTitleText(
              text: "change_your_email_and_password".tr(),
              color: blue600,
              fontSize: 16,
              align: TextAlign.start,
            ),
            SizedBox(height: edge * 1.6),

            // ── Email row ──────────────────────────────────────
            _ContactInfoTile(
              value: user?.email ?? 'email_hint'.tr(),
              onTap: () => context.pushNamed(
                Routes.accountContactPasswordScreen,
                arguments: FlowType.updateEmail,
              ),
            ),
            SizedBox(height: edge * 0.4),

            // ── Phone row ──────────────────────────────────────
            _ContactInfoTile(
              value: user?.phoneNumber != null ? '\u200E${user!.phoneNumber}' : '',
              onTap: () => context.pushNamed(
                Routes.accountContactPasswordScreen,
                arguments: FlowType.updatePhone,
              ),
            ),

            SizedBox(height: edge),
            TitleText(
              text: "link_account".tr(),
              fontSize: 16,
              align: TextAlign.start,
              color: blue800,
            ),
            SizedBox(height: edge * 0.4),

            // ── Social rows ────────────────────────────────────
            _SocialLinkTile(
              icon: Assets.svgsFacebook,
              titleKey: "facebook_account",
              isAr: isAr,
              isLinked: false,
              onTap: () {},
            ),
            SizedBox(height: edge * 0.4),
            _SocialLinkTile(
              icon: Assets.svgsApple,
              titleKey: "apple_account",
              isAr: isAr,
              isLinked: false,
              onTap: () {},
            ),
            SizedBox(height: edge * 0.4),
            _SocialLinkTile(
              icon: Assets.svgsGoogle,
              titleKey: "google_account",
              isAr: isAr,
              isLinked: false,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Email / Phone tile
// ─────────────────────────────────────────────────────────────
class _ContactInfoTile extends StatelessWidget {
  final String value;
  final VoidCallback onTap;

  const _ContactInfoTile({required this.value, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(edge * 0.75),
        decoration: BoxDecoration(
          color: blue50,
          borderRadius: BorderRadius.circular(radiusInput),
        ),
        child: Row(
          children: [
            Expanded(
              child: SubTitleText(
                text: value,
                align: TextAlign.start,
                fontSize: 16,
                color: blue800,
              ),
            ),
            SvgPicture.asset(
              Assets.svgsPen,
              colorFilter: ColorFilter.mode(mainBlueColor, BlendMode.srcIn),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Social link tile
// ─────────────────────────────────────────────────────────────
class _SocialLinkTile extends StatelessWidget {
  final String icon;
  final String titleKey;
  final bool isLinked;
  final bool isAr;
  final VoidCallback onTap;

  const _SocialLinkTile({
    required this.icon,
    required this.titleKey,
    required this.isLinked,
    required this.isAr,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(edge * 0.75),
        decoration: BoxDecoration(
          color: blue50,
          borderRadius: BorderRadius.circular(radiusInput),
        ),
        child: Row(
          children: [
            SvgPicture.asset(icon, width: 50.w, height: 50.w),
            SizedBox(width: edge * 0.55),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      TitleText(
                        text: titleKey.tr(),
                        align: TextAlign.start,
                        color: blue800,
                        fontSize: 16,
                      ),
                      SizedBox(width: edge * 0.1),
                      // linked = green check, unlinked = red X
                      Container(
                        padding: EdgeInsets.all(edge * 0.05),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isLinked ? Colors.green : mainRedColor,
                        ),
                        child: Icon(
                          isLinked ? Icons.check : Icons.clear,
                          color: whiteColor,
                          size: 13.w,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: edge * 0.15),
                  SubTitleText(
                    text: isLinked ? "linked".tr() : "press_to_link".tr(),
                    fontSize: 14,
                    color: blue600,
                  ),
                ],
              ),
            ),
            Transform.rotate(
              angle: !isAr ? 3.14 : 0,
              child: SvgPicture.asset(Assets.svgsArrowLeft),
            ),
          ],
        ),
      ),
    );
  }
}
