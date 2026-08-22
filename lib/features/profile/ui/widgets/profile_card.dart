import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/widgets/full_screen_image_viewer.dart';
import '../../../../core/theming/widgets/profile_image_widget.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../login/data/models/login_response.dart';
import '../../logic/profile_cubit.dart';
import '../../logic/profile_state.dart';
import 'qr_dialog.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<ProfileCubit, ProfileState, UserDataModel?>(
      selector: (state) => state.maybeWhen(
        idle: (userData, _) => userData,
        orElse: () => null,
      ),
      builder: (context, state) {
        // Rebuilt on account switch as well as on profile changes: this reads
        // the active account directly rather than the selected state, so on its
        // own the BlocSelector only refreshes when ProfileCubit emits — and
        // switching between a parent and a child emits nothing, leaving the
        // previous account's avatar and name on screen.
        return ValueListenableBuilder<String?>(
          valueListenable: UserUtilities().activeAccountNotifier,
          builder: (context, _, _) => _buildCard(context),
        );
      },
    );
  }

  Widget _buildCard(BuildContext context) {
    final user = UserUtilities().userDataForActiveAccount;

    // Which default illustration stands in when there is no photo. The flag is
    // named for teachers but means "an adult" — see DataConfirmationDialogBox,
    // which passes isParent to it — and profileImageWidget's own default only
    // recognises teachers, so a parent was falling through to the student
    // avatar. This card always shows the signed-in user, so it can answer for
    // itself rather than leaving it to that default.
    final isAdultAccount = user?.userType == UserTypeEnum.teacher.name ||
        user?.userType == UserTypeEnum.parent.name;

    return Container(
          decoration: BoxDecoration(
            color:  UserUtilities().userDataForActiveAccount?.userType== UserTypeEnum.teacher.name
                ? mainBlueColor
                : mainBlueColor,
            borderRadius: BorderRadius.circular(radius),
          ),
          padding: EdgeInsets.only(
            left: edge,
            top: edge,
            right: edge,
            bottom: 0.5 * edge,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  PressScale(
                    onTap: () {
                      final imgUrl = user?.profileImage ?? "";
                      final isMale = user?.gender == GenderTypeEnum.male.name;
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => FullScreenImageViewer(
                            imageUrl: imgUrl,
                            heroTag: 'profile_card_avatar',
                            fallbackWidget: profileImageWidget(
                              imgUrl,
                              alignment: const Alignment(0.0, 0.3),
                              isMale: isMale,
                              isTeacher: isAdultAccount,
                            ),
                          ),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(2),
                      child: ClipOval(
                        child: SizedBox(
                          width: 44,
                          height: 44,
                          child: profileImageWidget(
                            user?.profileImage ?? "",
                            alignment: const Alignment(0.0, 0.3),
                            isMale: user?.gender == GenderTypeEnum.male.name,
                            isTeacher: isAdultAccount,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: edge * 0.7),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SubTitleText(
                        text: "welcome".tr(),
                        fontSize: 14,
                        color: whiteColor,
                      ),
                      Row(
                        children: [
                          TitleText(
                            text: UserUtilities().displayName,
                            fontSize: 18,
                            color: whiteColor,
                          ),
                          if (user?.isDependent != true) ...[
                            SizedBox(width: edge * 0.1),
                            SvgPicture.asset(
                              Assets.svgsVerified,
                              colorFilter: ColorFilter.mode(
                                ((user?.isProfileCompleted ?? false) ||
                                        (user?.userType == UserTypeEnum.parent.name &&
                                            (user?.isPhoneVerified ?? false)))
                                    ? mainGreenColor
                                    : blue300,
                                BlendMode.srcIn,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                  Spacer(),
                  PressScale(
                    onTap: () {
                      showQrBottomSheet(context);
                    },
                    child: SvgPicture.asset(Assets.svgsProfileQrCode),
                  ),
                ],
              ),
              SizedBox(height: edge * 0.5),
            ],
          ),
    );
  }
}
