import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/features/register_teacher/logic/register_teacher_state.dart';
import 'package:flutter/material.dart' hide Stepper;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'widgets/login_information.dart';
import '../../../core/constants/dimensions_constants.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/go_button.dart';
import '../../../core/theming/widgets/stepper_widget.dart';
import '../../../core/theming/widgets/title_text.dart';

import '../logic/register_teacher_cubit.dart';

import 'widgets/personal_information.dart';
import 'widgets/teacher_account_confirmation.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class TeacherRegisterScreen extends StatefulWidget {
  const TeacherRegisterScreen({super.key});

  @override
  State<TeacherRegisterScreen> createState() => _TeacherRegisterScreenState();
}

class _TeacherRegisterScreenState extends State<TeacherRegisterScreen> {
  

   @override
   Widget build(BuildContext context) {
     return BlocConsumer<RegisterTeacherCubit, RegisterTeacherState>(
      listener: (context, state) {
        state.whenOrNull(
          error: (message, errors) {
            context.showErrorToast(message);
          },
        );
      },
       builder: (context, state) {
         final cubit = context.read<RegisterTeacherCubit>();

         return Scaffold(
           resizeToAvoidBottomInset: true,
           backgroundColor: teacherBlack,
          appBar: AppBar(
            toolbarHeight: 70.h,
            leadingWidth: width.w > 700 ? 150 : 70,
            backgroundColor: teacherBlack,
            title: TitleText(
              text: 'create_account'.tr(),
              color: whiteColor,
              fontSize: 20,
            ),
            centerTitle: true,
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
            //     padding:.all(edge*0.6),
            //     margin:  .all(edge*0.9),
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
            //           teacherBlack,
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
            decoration: const BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
             child: Column(
               children: [
                NewStepper(
                  currentStep: cubit.currentStep,
                  stepLabels: cubit.stepLabels,
                  widgetColor: teacherBlack,
                ),
                 Expanded(child: _buildStepContent(context, cubit,)),
               ],
             ),
           ),
         );
       },
     );
   }

  Widget _buildStepContent(BuildContext context, RegisterTeacherCubit cubit,) {
    switch (cubit.currentStep) {
      case 0:
        return _personalStep();
      case 1:
        return _loginInformationStep();
      case 2:
        return const TeacherAccountConfirmation();
       default:
        return Container();
    }
  }

  Widget _personalStep() {
     final cubit=context.read<RegisterTeacherCubit>();

    return Column(
      children: [
        const Expanded(
          child: SingleChildScrollView(
           child: PersonalInformation(setOldData: false,),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(bottom: edge),
          child: GoButton(
            fun: () =>cubit.validatePersonalInfoForRegistration(),
            titleKey: "continue".tr(),
            loaderColor: Colors.white,
            btColor: teacherBlack,
            loading: cubit.state is Loading,
          ),
        ),
      ],
    );
  }

  Widget _loginInformationStep() {
     final cubit=context.read<RegisterTeacherCubit>();

    return Column(
      children: [
        const Expanded(child: LoginInformation()),
        Padding(
          padding: EdgeInsets.only(bottom: edge),
          child: GoButton(
            fun: () =>cubit.validateLoginInfo(),
            titleKey: "continue".tr(),
            loading: cubit.state is Loading,
            btColor: teacherBlack,
          ),
        ),
      ],

    );
}
}
