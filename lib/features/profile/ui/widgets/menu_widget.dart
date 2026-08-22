import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
//import 'package:el_moasser_app/features/settings/logic/settings_cubit.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/string_constants.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/services/navigation_service.dart';
import '../../../../core/theming/widgets/press_scale.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../landing/logic/landing_cubit.dart';
import '../../../landing/logic/user_role.dart';
import '../../logic/profile_cubit.dart';
import 'log_out_to_parent_bottom_sheet.dart';
import 'logout_dialog.dart';
import 'sharing_app_dialog.dart';

class MenuWidget extends StatefulWidget {
  const MenuWidget({super.key});

  @override
  State<MenuWidget> createState() => _MenuWidgetState();
}

class _MenuWidgetState extends State<MenuWidget> {
  bool get isGuest => !UserUtilities().isAuthenticated;

  UserRole get _role => context.read<LandingCubit>().role;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (_role is StudentRole || _role is TeacherRole) ...[
          menuCard(
            "bookmarks".tr(),
            () => context.pushNamed(Routes.bookmarksScreen),
            context,
            isLocked: isGuest,
          ),
          SizedBox(height: edge * 0.4),
          if(_role is TeacherRole)
            ...[
              menuCard(
                "my_questions".tr(),
                    () => context.pushNamed(Routes.teacherQuestions),
                context,
                isLocked: isGuest,
              ),
              SizedBox(height: edge * 0.4),
            ],

          if (!(UserUtilities().loginData?.actAsChild ?? false) && _role is! TeacherRole) ...[
            menuCard(
              "parents".tr(),
              () => context.pushNamed(Routes.parentsScreen),
              context,
              isLocked: isGuest,
            ),
            SizedBox(height: edge * 0.4),
          ],
        ],
        menuCard(
          "technical_support_and_complaints".tr(),
          () => context.pushNamed(Routes.technicalSupportAndComplaintsScreen),
          context,
        ),

        SizedBox(height: edge * 0.4),
        menuCard(
          "settings".tr(),
          () async {
            await context.pushNamed(Routes.settingsScreen);

            // Refresh when returning
            if (context.mounted) {
              context.read<ProfileCubit>().refreshAll(callProfile: true);
            }
          },
          context,
          isLocked: isGuest,
        ),
        SizedBox(height: edge * 0.4),
        // if (!(UserUtilities().loginData?.actAsChild ?? false)) ...[
        //   menuCard(
        //     "settings".tr(),
        //     () async {
        //       await context.pushNamed(Routes.settingsScreen);
        //
        //       // Refresh when returning
        //       if (context.mounted) {
        //         context.read<ProfileCubit>().refreshAll();
        //       }
        //     },
        //     context,
        //     isLocked: isGuest,
        //   ),
        //   SizedBox(height: edge * 0.4),
        // ],
        menuCard("rating_app".tr(), () async {
          final inAppReview = InAppReview.instance;

          try {
            await inAppReview.requestReview();
          } catch (_) {}

          // Always open store after — since requestReview() gives no feedback
          // whether dialog actually showed or not
          final String url;
          if (Platform.isIOS) {
            url = appStoreUrl;
          } else if (Platform.isAndroid) {
            url = googlePlayUrl;
          } else {
            url = appGalleryUrl; // Huawei
          }

          await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
        }, context),
        SizedBox(height: edge * 0.4),
        menuCard("sharing_app".tr(), () => showSharingAppDialog(context), context),
        SizedBox(height: edge * 0.4),
        menuCard("contact_us".tr(), () => context.pushNamed(Routes.contactUs), context),
        SizedBox(height: edge * 0.4),
        if (UserUtilities().loginData?.actAsChild ?? false)
          menuCard("logout_to_parent_account".tr(), () {
            showLogoutToParentBottomSheet(context);
          }, context)
        else
          menuCard("logout".tr(), () {
            showLogoutBottomSheet(
              context,
              onConfirm: () async {
                if (!NavigationService.isLoggingOut && context.mounted) {
                  await NavigationService.handleLogout();
                }
              },
            );
          }, context),
      ],
    );
  }
}

Widget menuCard(String text, final Function fun, BuildContext context, {bool isLocked = false}) {
  return PressScale(
    // null when locked: PressScale also suppresses the press animation, so a
    // locked row does not read as tappable.
    onTap: isLocked ? null : () => fun(),
    child: Container(
      padding: EdgeInsets.all(edge * 0.75),
      decoration: BoxDecoration(
        color: isLocked ? blue100 : blue50,
        borderRadius: BorderRadius.circular(radiusInput),
      ),
      child: Row(
        children: [
          SubTitleText(text: text),
          Spacer(),
          isLocked
              ? SvgPicture.asset(Assets.svgsProfileLock)
              : Transform.rotate(
                  angle: !(context.locale.languageCode == "ar") ? 3.14 : 0,
                  child: SvgPicture.asset(Assets.svgsArrowLeft),
                ),
        ],
      ),
    ),
  );
}
