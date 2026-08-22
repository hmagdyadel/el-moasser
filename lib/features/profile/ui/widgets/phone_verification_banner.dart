import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/di/dependency_injection.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../../account_contact_settings/data/enums/flow_type.dart';
import '../../../account_contact_settings/data/repos/account_contact_settings_repo.dart';
import '../../../account_contact_settings/logic/account_contact_settings_cubit.dart';
import '../../logic/profile_cubit.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class PhoneVerificationBanner extends StatelessWidget {
  const PhoneVerificationBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';

    return ValueListenableBuilder<bool?>(
      valueListenable: UserUtilities().phoneVerificationNotifier,
      builder: (context, isPhoneVerified, _) {
        if (isPhoneVerified ?? true) return const SizedBox.shrink();

        return Column(
          children: [
            PressScale(
              onTap: () async {
                final cubit = AccountContactSettingsCubit(
                  getIt<AccountContactSettingsRepo>(),
                  flowType: FlowType.verifyPhone,
                );
                await context.pushNamed(
                  Routes.accountContactOtpScreen,
                  arguments: cubit,
                );

                if (context.mounted) {
                  context.read<ProfileCubit>().refreshAll(callProfile: true);
                }
              },
              child: Container(
                padding: EdgeInsets.all(edge),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(radiusInput),
                  color: verifyPhoneContainer,
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(Assets.svgsVerifyPhone),
                    SizedBox(width: edge * 0.4),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              TitleText(
                                text: "phone_not_verified_title".tr(),
                                fontSize: 16,
                                color: mainOrangeColor,
                              ),
                              SizedBox(width: 5),
                              if (UserUtilities().userDataForActiveAccount?.userType !=
                                  UserTypeEnum.parent.name)
                                SubTitleText(
                                  text: "(5 ${"the_points".tr()})",
                                  color: mainOrangeColor,
                                ),
                            ],
                          ),
                          SizedBox(height: edge * 0.2),
                          SubTitleText(
                            text: "phone_not_verified_hint".tr(),
                            fontSize: 14,
                            color: mainOrangeColor,
                            align: TextAlign.start,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: edge * 0.4),
                    Transform.rotate(
                      angle: isArabic ? 0 : pi,
                      child: SvgPicture.asset(
                        Assets.svgsArrowLeft,
                        colorFilter: ColorFilter.mode(
                          mainOrangeColor,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: edge),
          ],
        );
      },
    );
  }
}
