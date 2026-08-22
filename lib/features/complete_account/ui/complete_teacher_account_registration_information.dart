
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/helpers/user_utilities.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/go_button.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import '../../directorates/logic/directorates_cubit.dart';
import '../../governorates/logic/governorates_cubit.dart';
import '../../schools/logic/schools_cubit.dart';
import '../logic/complete_account_cubit.dart';
import '../logic/complete_account_states.dart';
import '../logic/teacher_subjects_cubit.dart';
import 'widgets/location_widget.dart';
import 'widgets/teaching_information.dart';

class CompletingTeacherRegistrationInformation extends StatefulWidget {
  const CompletingTeacherRegistrationInformation({super.key});

  @override
  State<CompletingTeacherRegistrationInformation> createState() =>
      _CompletingInformationState();
}

class _CompletingInformationState
    extends State<CompletingTeacherRegistrationInformation> {
  late final governoratesCubit = context.read<GovernoratesCubit>();
  late final directorateCubit = context.read<DirectoratesCubit>();
  late final schoolsCubit = context.read<SchoolsCubit>();
  late final completeAccountCubit = context.read<CompleteAccountCubit>();
  late final teacherSubjectsCubit = context.read<TeacherSubjectsCubit>();

  @override
  void initState() {
    super.initState();
    teacherSubjectsCubit.loadSavedSubjects();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          context.pushNamedAndRemoveUntil(
            Routes.landingScreen,
            predicate: false,
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: TitleText(
            text: "completingInformation".tr(),
            color: mainBlueColor,
          ),
          centerTitle: false,
          leading: SizedBox.shrink(),
          leadingWidth: 0,
          actions: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: edge),
              child: GestureDetector(
                onTap: () => context.pushNamedAndRemoveUntil(
                  Routes.landingScreen,
                  predicate: false,
                ),
                child: TitleText(
                  text: "skip".tr(),
                  color: mainBlueColor,
                  fontSize: 16,
                ),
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
                              child: SubTitleText(
                                text: "complete_your_data".tr(),
                                color: blue900,
                                align: TextAlign.start,
                              ),
                            ),
                            SizedBox(width: 8),
                            SvgPicture.asset(Assets.svgsVerified),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: edge),

              LocationWidget(hasPhone: true, usePoints: false),

              SizedBox(height: edge),
              TeachingInformation(),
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
                        newSchoolName: schoolsCubit.customSchoolName.text,
                        image: null,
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
                  UserUtilities().activeChildForParent = null;
                  context.pushNamedAndRemoveUntil(
                    Routes.landingScreen,
                    predicate: false,
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
