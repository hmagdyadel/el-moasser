//this file used in student

import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/features/complete_account/logic/complete_account_cubit.dart';
import 'package:el_moasser_app/features/complete_account/ui/widgets/location_widget.dart';
import 'package:el_moasser_app/features/schools/logic/schools_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/constants/string_constants.dart';
import '../../../core/di/dependency_injection.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/helpers/user_utilities.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/go_button.dart';
import '../../../core/theming/widgets/inner_app_bar.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import '../../account_contact_settings/data/enums/flow_type.dart';
import '../../account_contact_settings/data/repos/account_contact_settings_repo.dart';
import '../../account_contact_settings/logic/account_contact_settings_cubit.dart';
import '../logic/complete_account_states.dart';
import '../../directorates/logic/directorates_cubit.dart';
import '../../fraction_progress/logic/progress_cubit.dart';
import '../../governorates/logic/governorates_cubit.dart';
import '../../login/data/models/login_response.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';
class CompleteInformationSettingsScreen extends StatefulWidget {
  const CompleteInformationSettingsScreen({super.key, this.isChild = false});

  final bool isChild;

  @override
  State<CompleteInformationSettingsScreen> createState() => _CompleteInformationState();
}

class _CompleteInformationState extends State<CompleteInformationSettingsScreen> {
  late final governoratesCubit = context.read<GovernoratesCubit>();
  late final directorateCubit = context.read<DirectoratesCubit>();
  late final schoolsCubit = context.read<SchoolsCubit>();
  //late final completionProgressCubit = context.read<CompletionProgressCubit>();
  late final completeAccountCubit = context.read<CompleteAccountCubit>();
  late final UserDataModel? user;

  // late final bool hadGov;
  // late final bool hadDir;
  // late final bool hadSchool;
   late final bool isPhoneVerified;
   @override
  void initState() {
    user = widget.isChild
        ? UserUtilities().activeChildForParent
        : UserUtilities().userDataForActiveAccount;
    isPhoneVerified = user?.isPhoneVerified ?? false;
    super.initState();
  }

  // @override
  // void initState() {
  //   super.initState();
  //
  //   isPhoneVerified = user?.isPhoneVerified ?? false;
  //   hadGov = user?.govId != null;
  //   hadDir = user?.dirId != null;
  //   hadSchool = user?.schoolId != null;
  //
  //   // Pre-fill cubits if user has saved data
  //   if (user?.governorate != null) {
  //     governoratesCubit.preSelect(user!.governorate!);
  //   }
  //
  //   governoratesCubit.getGovernorates();
  //
  //   if (user?.directorate != null) {
  //     directorateCubit.preSelect(user!.directorate!);
  //     // Also fetch the directorates list for this gov so user can change
  //     if (user?.govId != null) {
  //       directorateCubit.getDirectorates(user!.govId!);
  //     }
  //   }
  //   else {
  //     directorateCubit.resetSelection();
  //   }
  //
  //   if (user?.school != null) {
  //     schoolsCubit.preSelect(user!.school!);
  //     // Also fetch schools list so user can change
  //     if (user?.dirId != null) {
  //       schoolsCubit.getSchools(user!.dirId!);
  //     }
  //   } else {
  //     schoolsCubit.resetSelection();
  //   }
  //
  //   completionProgressCubit.update(
  //     hasGov: hadGov,
  //     hasDir: hadDir,
  //     hasSchool: hadSchool,
  //     hasPhone: isPhoneVerified,
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';
    final isChild = widget.isChild;
    final int total = isChild ? 15 : 20;

    //int completedFields = 0;
    //if (user?.govId != null) completedFields++;
    //if (user?.dirId != null) completedFields++;
    //if (user?.schoolId != null) completedFields++;
   // if (!isChild && user?.isPhoneVerified == true) completedFields++;

    //final double progress = total > 0 ? (completedFields * 5) / total : 0.0;

   // debugPrint("Progress: $progress");
    //debugPrint("Completed: ${completedFields * 5}");
   // debugPrint("Remaining: ${total - (completedFields * 5)}");
   // debugPrint("Total: $total");
   // debugPrint("isChild: $isChild");
    return Scaffold(
      appBar: InnerAppBar(
        title: "completingInformation".tr(),
        backGroundColor: whiteColor,
        backBt: true,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: edge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),

            // ── Header row ──────────────────────────────────────────
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: "complete_your_data".tr(),
                              style: TextStyle(
                                color: blue900,
                                fontSize: 16,
                                fontFamily: fontName,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            WidgetSpan(
                              alignment: PlaceholderAlignment.middle,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 6),
                                child: SvgPicture.asset(
                                  "$svgsUrl/verified.svg",
                                ),
                              ),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.start,
                      ),
                      SubTitleText(
                        text: "complete_your_data_hint".tr(),
                        color: blue600,
                        fontSize: 14,
                        align: TextAlign.start,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8),
                // Live progress — driven by CompletionProgressCubit
                BlocBuilder<CompletionProgressCubit, int>(
                  builder: (context, livePoints) {
                    final liveProgress = total > 0 ? livePoints / total : 0.0;
                    return SizedBox(
                      width: 60.w,
                      height: 60.w,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 50.w,
                            height: 50.w,
                            child: CircularProgressIndicator(
                              value: liveProgress.clamp(0.0, 1.0),
                              strokeWidth: 4,
                              backgroundColor: blue200,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                mainBlueColor,
                              ),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              TitleText(
                                text: "$livePoints",
                                color: blue900,
                                fontSize: 20,
                              ),
                              TitleText(
                                text: "/$total",
                                color: blue900,
                                fontSize: 14,
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),

            SizedBox(height: edge * 2),

            if (!isPhoneVerified && !isChild) ...[
              PressScale(
                onTap: () {
                  final cubit = AccountContactSettingsCubit(
                    getIt<AccountContactSettingsRepo>(),
                    flowType: FlowType.verifyPhone,
                  );
                  context.pushNamed(
                    Routes.accountContactOtpScreen,
                    arguments: cubit,
                  );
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
            LocationWidget(hasPhone: !isChild),


          ],
        ),
      ),
      bottomNavigationBar: Container(
        margin: .all(edge),
        child: BlocConsumer<CompleteAccountCubit, CompleteAccountStates>(
          builder: (context, state) {
            return GoButton(
              fun: () {
                completeAccountCubit.completeAccount(
                  govId: governoratesCubit.selectedGovernorate?.id,
                  dirId: directorateCubit.selectedDirectorate?.id,
                  schoolId: schoolsCubit.selectedSchool?.id,
                  newSchoolName: schoolsCubit.customSchoolName.text,
                );
              },
              titleKey: "save_data".tr(),
              loading: state is Loading,
            );
          },
          listener: (context, state) {
            state.whenOrNull(
              error: (error) {
                context.showErrorToast(error.errorMessage ?? "");
              },
              success: (response) {
                context.showSuccessToast("saved_edit_success".tr());
              },
            );
          },
        ),
      ),
    );
  }
}
