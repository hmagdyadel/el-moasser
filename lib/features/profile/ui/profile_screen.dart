import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/device_utilities.dart';
import '../../../core/helpers/user_utilities.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../home/ui/student_home/widgets/notifications_avatar.dart';
import '../../../core/constants/app_enums.dart';
import '../data/models/gamification_model.dart';
import '../logic/profile_cubit.dart';
import '../logic/profile_state.dart';
import 'widgets/menu_widget.dart';
import 'widgets/profile_card.dart';
import 'widgets/profile_score_widget.dart';
import 'widgets/verify_account_container.dart';

class ProfileScreen extends StatefulWidget {
  final VoidCallback? onLanguageChanged;

  const ProfileScreen({super.key, this.onLanguageChanged});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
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
          child: TitleText(text: "menu".tr(), fontSize: 20, color: mainBlueColor),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: edge),
            child: NotificationsAvatar(),
          ),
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
            // Gamification Widget - only for students
            if (UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.student.name)
              BlocSelector<ProfileCubit, ProfileState, ({GamificationModel? data, bool isLoading})>(
                selector: (state) => state.maybeWhen(
                  idle: (_, gamification) => (data: gamification, isLoading: false),
                  // Only the first load has nothing to show; a refresh keeps
                  // the cached values on screen instead of shimmering again.
                  orElse: () {
                    final cached = context.read<ProfileCubit>().cachedGamification;
                    return (data: cached, isLoading: cached == null);
                  },
                ),
                builder: (context, gamification) {
                  return ProfileScoreWidget(
                    gamification: gamification.data,
                    isLoading: gamification.isLoading,
                  );
                },
              ),
            SizedBox(height: edge * 1.05),
            TitleText(text: "about_account_and_app".tr(), fontSize: 20, color: blue800),
            SizedBox(height: edge * 0.6),
            // Verify Container - only rebuilds when profile completion changes
            if(!UserUtilities().isActingAsChild)
            BlocSelector<ProfileCubit, ProfileState, bool>(
              selector: (state) => state.maybeWhen(idle: (userData, _) => userData?.isProfileCompleted ?? true, orElse: () => UserUtilities().userDataForActiveAccount?.isProfileCompleted ?? true),
              builder: (context, isCompleted) {
                if (!isCompleted) {
                  return Column(
                    children: [
                      VerifyAccountContainer(),
                      SizedBox(height: edge * 0.4),
                    ],
                  );
                }
                return const SizedBox.shrink();
              },
            ),

            MenuWidget(),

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
