import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/features/register/logic/register_state.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart' hide Stepper;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/go_button.dart';
import '../../../core/theming/widgets/stepper_widget.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../login/data/models/login_response.dart';
import '../logic/register_cubit.dart';
import 'widgets/account_confirmation.dart';
import 'widgets/login_information.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class SeparateChildAccountScreen extends StatefulWidget {
  final UserDataModel childDetails;

  const SeparateChildAccountScreen({super.key, required this.childDetails});

  @override
  State<SeparateChildAccountScreen> createState() => _SeparateChildAccountScreenState();
}

class _SeparateChildAccountScreenState extends State<SeparateChildAccountScreen> {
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
          resizeToAvoidBottomInset: true,
          backgroundColor: mainBlueColor,
          appBar: AppBar(
            toolbarHeight: 70.h,
            leadingWidth: width.w > 500 ? 85 : 40 + (edge * 2),
            backgroundColor: mainBlueColor,
            title: TitleText(text: 'account_unlink_procedures'.tr(), color: whiteColor, fontSize: 20),
            centerTitle: true,
            leading: PressScale(
              onTap: () {
                if (cubit.currentStep > 0) {
                  cubit.changeStep(cubit.currentStep - 1);
                } else {
                  context.pop();
                }
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(color: blue50, shape: BoxShape.circle),
                  child: Transform.rotate(
                    angle: !(context.locale.languageCode == "ar") ? 0 : 3.14,
                    child: SvgPicture.asset(
                      Assets.svgsArrowLeft,
                      colorFilter:  ColorFilter.mode(mainBlueColor, BlendMode.srcIn),
                      width: 24,
                      height: 24,
                    ),
                  ),
                ),
              ),
            ),
          ),
          body: Container(
            margin: EdgeInsets.only(top: edge * 0.2),
            padding: EdgeInsets.only(top: edge, left: edge, right: edge),
            decoration: const BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
            ),
            child: Column(
              children: [
                NewStepper(currentStep: cubit.currentStep, stepLabels: cubit.separateChildStepLabels),
                Expanded(child: _buildStepContent(context, cubit, state)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStepContent(BuildContext context, RegisterCubit cubit, RegisterStates state) {
    switch (cubit.currentStep) {
      case 0:
        return _personalStep(state);
      case 1:
        return _loginInformationStep(state);
      case 2:
        return AccountConfirmation(studentId: widget.childDetails.id ?? '');
      default:
        return Container();
    }
  }

  Widget _personalStep(RegisterStates state) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SvgPicture.asset(Assets.svgsSeparateChildStep),
                SizedBox(height: edge),
                TitleText(text: "account_unlink_procedures".tr(), color: mainBlueColor, fontSize: 20),
                SizedBox(height: edge * 0.6),
                SubTitleText(text: "unlink_student_account_hint".tr(), color: blue700, fontSize: 16),
                SizedBox(height: edge * 2),
                Container(
                  padding: EdgeInsets.all(edge * 0.55),
                  decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInput)),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(edge * 0.45),
                        decoration: BoxDecoration(shape: BoxShape.circle, color: secBlueColor),
                        child: SvgPicture.asset(Assets.svgsMobile),
                      ),
                      SizedBox(width: edge * 0.4),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TitleText(text: "phone_and_number".tr(), color: blue800, fontSize: 16),
                          SubTitleText(text: "ensure_child_has_phone".tr(), color: blue800, fontSize: 16),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: edge * 0.4),
                Container(
                  padding: EdgeInsets.all(edge * 0.55),
                  decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInput)),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(edge * 0.45),
                        decoration: BoxDecoration(shape: BoxShape.circle, color: Color(0xffCCFFE8)),
                        child: SvgPicture.asset(Assets.svgsAnalytics),
                      ),
                      SizedBox(width: edge * 0.4),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              TitleText(text: "follow_analytics".tr(), color: blue800, fontSize: 16),
                              SizedBox(width: edge * 0.2),
                              Container(
                                padding: EdgeInsets.all(edge * 0.15),
                                decoration: BoxDecoration(shape: BoxShape.circle, color: mainGreenColor),
                                child: Icon(
                                  Icons.check,
                                  color: whiteColor,
                                  size: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SubTitleText(text: "account_will_remain_linked".tr(), color: blue800, fontSize: 16),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(bottom: edge),
          child: GoButton(
            fun: () => context.read<RegisterCubit>().changeStep(1),
            titleKey: "continue".tr(),
            loaderColor: Colors.white,
            loading: state is Loading,
          ),
        ),
      ],
    );
  }

  Widget _loginInformationStep(RegisterStates state) {
    return Column(
      children: [
        const Expanded(child: LoginInformation()),
        Padding(
          padding: EdgeInsets.only(bottom: edge),
          child: GoButton(
            fun: () => context.read<RegisterCubit>().separateChild(widget.childDetails.id ?? ""),
            titleKey: "continue".tr(),
            loading: state is Loading,
          ),
        ),
      ],
    );
  }
}
