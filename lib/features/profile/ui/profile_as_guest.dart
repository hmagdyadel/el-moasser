import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/device_utilities.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../home/ui/student_home/widgets/notifications_avatar.dart';
import 'widgets/guest_profile_card.dart';
import 'widgets/menu_widget.dart';
import 'widgets/profile_score_widget.dart';

class ProfileAsGuest extends StatelessWidget {
  const ProfileAsGuest({super.key});

  @override
  Widget build(BuildContext context) {
    final currentLocale = context.locale;
    return Scaffold(
      key: ValueKey(currentLocale.languageCode),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Padding(
          padding: EdgeInsets.only(top: edge, right: edge, left: edge),
          child: TitleText(
            text: "menu".tr(),
            fontSize: 20,
            color: mainBlueColor,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: edge),
            child: NotificationsAvatar(),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: edge),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: edge * 0.4),
              GuestProfileCard(),
              SizedBox(height: edge * 0.4),
              ProfileScoreWidget(),
              SizedBox(height: edge * 0.4),
              MenuWidget(),
              SizedBox(height: edge),
              SizedBox(height: edge),
              Center(
                child: SubTitleText(
                  text: 'V:${DeviceUtilities().appVersion}',
                  color: blue500,
                ),
              ),
              SizedBox(height: edge*1.5),
            ],
          ),
        ),
      ),
    );
  }
}
