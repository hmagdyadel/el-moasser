import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/device_utilities.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/qr_scanner.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../home/ui/student_home/widgets/notifications_avatar.dart';
import '../logic/profile_cubit.dart';
import 'widgets/menu_widget.dart';
import 'widgets/profile_card.dart';
import 'widgets/verify_teacher_account_container.dart';

class TeacherProfileScreen extends StatefulWidget {
  final VoidCallback? onLanguageChanged;

  const TeacherProfileScreen({super.key, this.onLanguageChanged});

  @override
  State<TeacherProfileScreen> createState() => _TeacherProfileScreenState();
}

class _TeacherProfileScreenState extends State<TeacherProfileScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().refreshAll(callProfile: true);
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
          child: TitleText(
            text: "menu".tr(),
            fontSize: 20,
            color: mainBlueColor,
          ),
        ),
        actions: [
          QrScanner(),
          NotificationsAvatar(),
          // NotificationsAvatar brings its own edge * 0.25 margin, so a full
          // `edge` here matches the teacher home header and every student tab,
          // keeping the icon at the same distance from the screen edge.
          SizedBox(width: edge),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: edge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: edge * 0.4),
            ProfileCard(),
            SizedBox(height: edge * 0.4),
            SizedBox(height: edge * 1.05),
            TitleText(
              text: "about_account_and_app".tr(),
              fontSize: 20,
              color: blue800,
            ),
            SizedBox(height: edge * 0.6),
            if (!(UserUtilities().loginData?.userData.isProfileCompleted ??
                false))
              VerifyTeacherAccountContainer(),
            SizedBox(height: edge * 0.4),

            MenuWidget(),

            SizedBox(height: edge),
            Center(
              child: SubTitleText(
                text: 'V:${DeviceUtilities().appVersion}',
                color: blue500,
              ),
            ),

            SizedBox(height: edge * 1.5),
          ],
        ),
      ),
    );
  }
}
