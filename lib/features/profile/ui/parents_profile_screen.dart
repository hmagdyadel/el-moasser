import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/device_utilities.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../logic/profile_cubit.dart';
import 'widgets/menu_widget.dart';
import 'widgets/phone_verification_banner.dart';
import 'widgets/profile_card.dart';

class ParentsProfileScreen extends StatefulWidget {
  final VoidCallback? onLanguageChanged;

  const ParentsProfileScreen({super.key, this.onLanguageChanged});

  @override
  State<ParentsProfileScreen> createState() => _ParentsProfileScreenState();
}

class _ParentsProfileScreenState extends State<ParentsProfileScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().refreshProfileOnly();
  }

  @override
  Widget build(BuildContext context) {
    final currentLocale = context.locale;
    return Scaffold(
      key: ValueKey(currentLocale.languageCode),

      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        title: Padding(
          padding: EdgeInsets.only(top: edge, right: edge, left: edge),
          child: TitleText(text: "menu".tr(), fontSize: 20, color: mainBlueColor),
        ),
        // actions: [
        //   Padding(
        //     padding: EdgeInsets.symmetric(horizontal: edge),
        //     child: NotificationsAvatar(),
        //   ),
        // ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: edge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: edge * 0.4),
            ProfileCard(),
            SizedBox(height: edge * 1.05),
            const PhoneVerificationBanner(),
            TitleText(text: "about_account_and_app".tr(), fontSize: 20, color: blue800),
            SizedBox(height: edge * 0.6),

            // Verify Container - only rebuilds when profile completion changes
            MenuWidget(),
            SizedBox(height: edge),

            SizedBox(height: edge),
            Center(
              child: SubTitleText(text: 'V:${DeviceUtilities().appVersion}', color: blue500),
            ),
            SizedBox(height: edge * 1.5),
          ],
        ),
      ),
    );
  }
}
