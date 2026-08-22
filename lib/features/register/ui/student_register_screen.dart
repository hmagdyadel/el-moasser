import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/features/directorates/logic/directorates_cubit.dart';
import 'package:el_moasser_app/features/governorates/logic/governorates_cubit.dart';
import 'package:el_moasser_app/features/grades/logic/grades_cubit.dart';
import 'package:el_moasser_app/features/register/logic/register_state.dart';
import 'package:el_moasser_app/features/schools/logic/schools_cubit.dart';
import 'package:flutter/material.dart' hide Stepper;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/go_button.dart';
import '../../../core/theming/widgets/stepper_widget.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../divisions/logic/divisions_cubit.dart';
import '../../education_type/logic/education_type_cubit.dart';
import '../../../core/constants/app_enums.dart';
import '../logic/register_cubit.dart';
import 'widgets/account_confirmation.dart';
import 'widgets/education_information.dart';
import 'widgets/login_information.dart';
import 'widgets/personal_information.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  void initState() {
    super.initState();
    context.read<EducationTypeCubit>().resetSelection();
    context.read<GovernoratesCubit>().resetSelection();
    context.read<DirectoratesCubit>().resetSelection();
    context.read<GradesCubit>().resetSelection();
    context.read<SchoolsCubit>().resetSelection();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegisterCubit, RegisterStates>(
      listener: (context, state) {
        state.whenOrNull(
          error: (message, errors) {
            context.showErrorToast(message);
          },
        );
      },
      builder: (context, state) {
        final cubit = context.read<RegisterCubit>();

        return Scaffold(
          resizeToAvoidBottomInset: true, // This is key for keyboard handling
          backgroundColor: mainBlueColor,
          appBar: AppBar(
            toolbarHeight: 70.h,
            backgroundColor: mainBlueColor,
            title: TitleText(
              text: 'create_account'.tr(),
              color: whiteColor,
              fontSize: 20,
            ),
            centerTitle: true,
            leadingWidth: width.w > 700 ? 150 : 70,
            elevation: 0,
            leading:Row(
              children: [
                SizedBox(width: edge),
                PressScale(
                  onTap: () {
                        if (cubit.currentStep > 0) {
                          cubit.changeStep(cubit.currentStep - 1);
                        } else {
                          context.pop();
                        }
                  },
                  child: Container(
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: blue50,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.arrow_back_ios_new_outlined,
                      color: mainBlueColor,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
            // leading: PressScale(
            //   onTap: () {
            //     if (cubit.currentStep > 0) {
            //       cubit.changeStep(cubit.currentStep - 1);
            //     } else {
            //       context.pop();
            //     }
            //   },
            //   child: Container(
            //     //padding:.all(16),
            //     margin:  .all(16),
            //     alignment: Alignment.center,
            //     decoration: const BoxDecoration(
            //       color: blue50,
            //       shape: BoxShape.circle,
            //     ),
            //     child: Transform.rotate(
            //       angle: !(context.locale.languageCode == "ar") ? 0 : 3.14,
            //       child: SvgPicture.asset(
            //         Assets.svgsArrowLeft,
            //         colorFilter:  ColorFilter.mode(
            //           mainBlueColor,
            //           BlendMode.srcIn,
            //         ),
            //         width: 24,
            //         height: 24,
            //       ),
            //     ),
            //   ),
            // ),
          ),
          body: Container(
            margin: EdgeInsets.only(top: edge * 0.2),
            padding: EdgeInsets.only(top: edge, left: edge, right: edge),
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                /// ✅ Stepper header
                NewStepper(
                  currentStep: cubit.currentStep,
                  stepLabels: cubit.stepLabels,
                ),

                /// ✅ Step content takes the REST of the available space
                Expanded(child: _buildStepContent(context, cubit, state)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStepContent(
    BuildContext context,
    RegisterCubit cubit,
    RegisterStates state,
  ) {
    switch (cubit.currentStep) {
      case 0:
        return _personalStep(state);

      case 1:
        return _loginInformationStep(state);

      case 2:
        return _educationStep(cubit);

      case 3:
        return const AccountConfirmation();

      default:
        return Container();
    }
  }

  // ✅ STEP 0 — Personal Information
  Widget _personalStep(RegisterStates state) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              //const Center(child: UserImage()),
              //SizedBox(height: edge * 0.5),
              const PersonalInformation(userType: UserTypeEnum.student,setOldData: false,),
              SizedBox(height: 40.h),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(bottom: edge),
          child: GoButton(
            fun: () => context.read<RegisterCubit>().validatePersonalInfoForRegistration(),
            titleKey: "continue".tr(),
            loaderColor: Colors.white,
            loading: state is Loading,
          ),
        ),
      ],
    );
  }

  // ✅ STEP 1 – Basic Info
  Widget _loginInformationStep(RegisterStates state) {
    return Column(
      children: [
        const Expanded(child: LoginInformation()),
        Padding(
          padding: EdgeInsets.only(bottom: edge),
          child: GoButton(
            fun: () => context.read<RegisterCubit>().validateLoginInfo(),
            titleKey: "continue".tr(),
            loading: state is Loading,
          ),
        ),
      ],
    );
  }

  // ✅ STEP 2 – Education Info
  Widget _educationStep(RegisterCubit cubit) {
    return Column(
      children: [
        const Expanded(child: EducationInformation()),
        Padding(
          padding: EdgeInsets.only(bottom: edge),
          child: GoButton(
            fun: () {
              context.read<RegisterCubit>().validateEducationInfo(
                hasDivision: context.read<GradesCubit>().selectedGrade?.metaData?.systemList?.isNotEmpty??false,
                divisionId: context.read<DivisionsCubit>().selectedDivision?.id,
                gradeId: context.read<GradesCubit>().selectedGrade?.id,
                educationTypeId: context.read<EducationTypeCubit>().selectedType?.id,
              );
            },
            titleKey: "continue".tr(),
            loading: cubit.state is Loading,
          ),
        ),
      ],
    );
  }
}
