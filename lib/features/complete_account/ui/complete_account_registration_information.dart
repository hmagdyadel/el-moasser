//will use when parent create child account

import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/features/complete_account/logic/complete_account_cubit.dart';
import 'package:el_moasser_app/features/complete_account/ui/widgets/location_widget.dart';
import 'package:el_moasser_app/features/schools/logic/schools_cubit.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/go_button.dart';
import '../../../core/theming/widgets/image_upload_widget.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../directorates/logic/directorates_cubit.dart';
import '../../../core/constants/app_enums.dart';
import '../../fraction_progress/logic/progress_cubit.dart';
import '../../fraction_progress/ui/fraction_progress.dart';
import '../../governorates/logic/governorates_cubit.dart';
import '../logic/complete_account_states.dart';
import 'widgets/invitation_widget.dart';
class CompletingRegistrationInformation extends StatefulWidget {
  const CompletingRegistrationInformation({super.key,this.useInvitationCode=true});
  final bool? useInvitationCode;
  @override
  State<CompletingRegistrationInformation> createState() => _CompletingInformationState();
}

class _CompletingInformationState extends State<CompletingRegistrationInformation> {
  late final governoratesCubit = context.read<GovernoratesCubit>();
  late final directorateCubit = context.read<DirectoratesCubit>();
  late final schoolsCubit = context.read<SchoolsCubit>();
  late final completeAccountCubit = context.read<CompleteAccountCubit>();
  XFile? selectedImage;


  void _onImageSelected(XFile? image) {
    selectedImage = image;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          context.pushNamedAndRemoveUntil(Routes.landingScreen, predicate: false);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: TitleText(text: "completingInformation".tr(), color: mainBlueColor),
          centerTitle: false,
          actions: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: edge),
              child: GestureDetector(
                onTap: () => context.pushNamedAndRemoveUntil(Routes.landingScreen, predicate: false),
                child: TitleText(text: "skip".tr(), color: mainBlueColor, fontSize: 16),
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: edge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: .start,
                          children: [
                            Flexible(
                              child: SubTitleText(text: "complete_your_data".tr(), color: blue900, align: TextAlign.start),
                            ),
                            SizedBox(width: 8),
                            SvgPicture.asset(Assets.svgsVerified),
                          ],
                        ),
                        SubTitleText(text: "complete_your_data_hint".tr(), color: blue600, fontSize: 14, align: TextAlign.start),
                      ],
                    ),
                  ),
                  SizedBox(width: 8),

                  SizedBox(
                    width: 70,
                    height: 70,
                    child: BlocBuilder<CompletionProgressCubit, int>(
                      builder: (context, value) {
                        return FractionProgress(current: value, total: 15);
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: edge),
              ImageUploadWidget(
                onImageSelected: _onImageSelected,
                currentImage: UserUtilities().userDataForActiveAccount?.profileImage,
                // Same account being completed, so the signed-in type is the
                // subject's type — a parent gets the adult presets.
                useAdultAvatars: UserUtilities().userDataForActiveAccount?.userType ==
                    UserTypeEnum.parent.name,
              ),
              SizedBox(height: edge),

              LocationWidget(hasPhone: false,),
              if(widget.useInvitationCode??true)
              InvitationWidget()
            ],
          ),
        ),
        bottomNavigationBar: Container(
          margin: .all(edge),
          child: BlocConsumer<CompleteAccountCubit, CompleteAccountStates>(
            builder: (context, state) {
              return Column(
                mainAxisSize: .min,
                children: [
                  GoButton(
                    fun: () {
                      completeAccountCubit.completeAccount(
                          govId: governoratesCubit.selectedGovernorate?.id,
                          dirId: directorateCubit.selectedDirectorate?.id,
                          schoolId: schoolsCubit.selectedSchool?.id,
                          newSchoolName:  schoolsCubit.customSchoolName.text,
                          image:selectedImage!=null?File(selectedImage!.path):null

                      );
                    },
                    titleKey: "save_data".tr(),
                    loading: state is Loading,
                  ),
                  SizedBox(height: edge),
                ],
              );
            },
            listener: (context, state) {
              state.whenOrNull(
                error: (error) {
                  context.showErrorToast(error.errorMessage ?? "");
                },
                success: (response) {
                  UserUtilities().activeChildForParent=null;
                  context.pushNamedAndRemoveUntil(Routes.landingScreen, predicate: false);
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
