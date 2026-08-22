 import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/models/success_screen_arguments.dart';
import '../../../core/routing/direction_routing.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/go_button.dart';
import '../../../core/theming/widgets/stepper_widget.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import '../data/model/forget_password_otp_arguments.dart';
import '../logic/forget_password_cubit.dart';
import '../logic/forget_password_states.dart';
import 'widgets/check_email_or_phone.dart';
import 'widgets/check_otp_widget.dart';
import 'widgets/reset_password_widget.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  late final cubit = context.read<ForgetPasswordCubit>();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ForgetPasswordCubit, ForgetPasswordStates>(
      listener: (context, state){
        state.whenOrNull(
            // emptyInput: () {
            //   context.showErrorToast("empty_input".tr());
            // },
            // success: (forgetPasswordResponse) async {
            //   setState(() {
            //     cubit.stepCompleted[cubit.currentStep] = true;
            //     cubit.currentStep = cubit.currentStep+1;
            //   });
            // },
            error: (error) {
              WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                context.showErrorToast(error.errorMessage??"");
              });
            },
          successRestPassword: (){
            var args=SuccessScreenArguments(
                headTitle: "congratulations".tr(),
                lottieUrl: Assets.lottieFilesPassResetSuccessfully,
                title: "password_updated_successfully".tr(),
                subtitle: "login_with_new_password".tr(),
                buttonText: "login".tr(),
                fun: (){
                  context.pushNamedAndRemoveUntil(Routes.loginScreen, predicate: false);
                }
            );


            context.pushNamedAndRemoveUntil(
                Routes.successScreen,
                predicate: false,
                arguments: args,
                slideDirection: SlideDirection.bottomToTop
            ).then((_){
              cubit. currentStep=0;

            });

          }
        );
      },
        builder: (context, state) {
      return Scaffold(
        resizeToAvoidBottomInset: false, // Prevent button from being pushed up above the keyboard
        backgroundColor: mainBlueColor,
        appBar: AppBar(
          toolbarHeight: 70.h,
          leadingWidth: width.w > 500 ? 85 : 50,
          backgroundColor: mainBlueColor,
          title: TitleText(
            text: "forget_password_".tr(),
            color: whiteColor,
            fontSize: 20,
          ),
          centerTitle: true,
          leading: PressScale(
            onTap: () {
              if (cubit.currentStep > 0) {
                cubit.onBackPress(cubit.currentStep - 1);
              } else {
                context.pop();
              }
            },
            child: Padding(
                padding: EdgeInsets.symmetric(horizontal: edge * 0.4),
                // Reduced padding to allow more space
                child: Container(
                  width: 40.w,
                  height: 40.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: blue50, shape: BoxShape.circle),
                  child: !(context.locale.languageCode=="ar")
                      ? SvgPicture.asset(
                    Assets.svgsArrowLeft,
                          colorFilter:
                              ColorFilter.mode(mainBlueColor, BlendMode.srcIn),
                          width: 20, // Added explicit width
                          height: 20, // Added explicit height
                        )
                      : Transform.rotate(
                          angle: 3.14,
                          child: SvgPicture.asset(
                            Assets.svgsArrowLeft,
                            colorFilter: ColorFilter.mode(
                                mainBlueColor, BlendMode.srcIn),
                            width: 20, // Added explicit width
                            height: 20, // Added explicit height
                          ),
                        ),
                )),
          ),
        ),
        body: Container(

          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Column(
            children: [
              SizedBox(height: edge,),
              NewStepper(
                currentStep: cubit.currentStep,
                stepLabels: cubit.steps,
              ),
              SizedBox(height: edge/2,),
              _buildStepContent(cubit),
              if(cubit.currentStep!=1)
              Padding(
                padding:  EdgeInsets.all(edge),
                child: GoButton(
                  fun: () =>cubit.nextStep(),
                  titleKey:cubit.currentStep==0?
                  "continue".tr():
                  "confirm".tr(),
                  loading: state is Loading,
                ),
              ),
              SizedBox(
                height: edge,
              )
            ],
          ),


        ),
      );
    });
  }

  Widget _buildStepContent(ForgetPasswordCubit cubit) {
    // Return different content based on the current step
    Widget stepContent;
    switch (cubit.currentStep) {
      case 0:
        stepContent =  CheckEmailOrPhone();
        break;
     case 1:
        stepContent =  CheckOtpWidget(
          arguments: ForgetPassOtpArguments(
              isPhone: cubit.isPhoneNumber(cubit.user.text),
              user: cubit.user.text,
              onSubmit: (String code) {
                cubit.checkOtp(code);
              }
          ),
        );
        break;
      case 2:
        stepContent =ResetPasswordWidget();
    // case 1:
      //   stepContent = BlocConsumer<ForgetPasswordCubit, ForgetPasswordStates>(
      //     buildWhen: (previous, current) => current != previous,
      //     listenWhen: (previous, current) => current != previous,
      //     listener: (context, current) {
      //       current.whenOrNull(success: (response) async {
      //         if (response is CheckOtpResponse) {
      //           setState(() {
      //             cubit.moveToNextStep(2);
      //           });
      //         }
      //       }, error: (error) {
      //         WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      //           context.showErrorToast(error);
      //         });
      //       });
      //     },
      //     builder: (context, current) {
      //       final forgetCubit = cubit;
      //
      //       return CheckOtpWidget(
      //         arguments: ForgetPassOtpArguments(
      //           isPhone: forgetCubit.isPhoneNumber(forgetCubit.user.text),
      //           user: forgetCubit.user.text,
      //           resetToken: forgetCubit.sendOtpResponse?.data?.resetToken,
      //           onSubmit: (code) {
      //             forgetCubit.checkOtp(
      //               forgetCubit.sendOtpResponse?.data?.resetToken,otpCode: code
      //             );
      //           },
      //         ),
      //       );
      //     },
      //   );
      //
      //   break;
      //
      // case 2:
      //   stepContent = Column(
      //     children: [
      //       // Scrollable content area
      //       Expanded(
      //         child: SingleChildScrollView(
      //             // physics: const NeverScrollableScrollPhysics(),
      //             child: ResetPasswordWidget()),
      //       ),
      //       BlocConsumer<ForgetPasswordCubit, ForgetPasswordStates>(
      //           buildWhen: (previous, current) => current != previous,
      //           listenWhen: (previous, current) => current != previous,
      //           builder: (context, current) {
      //             final cubit = cubit;
      //             return GoButton(
      //               fun: () {
      //                 final isValid = cubit.validateResetPassword();
      //                 cubit.validateResetPassword();
      //                 if (isValid) {
      //                   cubit.resetPassword(
      //                       cubit.sendOtpResponse?.data?.resetToken);
      //                 }
      //               },
      //               titleKey: "confirm".tr(),
      //               loading: current is Loading,
      //             );
      //           },
      //           listener: (context, current) {
      //             current.whenOrNull(emptyInput: () {
      //               context.showErrorToast("empty_input".tr());
      //             }, success: (checkOtpResponse) async {
      //               context.pushNamedAndRemoveUntil(Routes.successScreen,
      //                   predicate: false,
      //                   arguments: SuccessScreenArguments(
      //                       headTitle: "congratulations".tr(),
      //                       lottieUrl: passResetSuccessfully,
      //                       title: "password_updated_successfully".tr(),
      //                       subtitle: "login_with_new_password".tr(),
      //                       buttonText: "login".tr(),
      //                       fun: () {
      //                         WidgetsBinding.instance
      //                             .addPostFrameCallback((callback) {
      //                           NavigationService.navigatorKey.currentContext
      //                               ?.pushNamedAndRemoveUntil(
      //                                   Routes.loginScreen,
      //                                   predicate: false);
      //                         });
      //                       }));
      //               cubit.moveToNextStep(0);
      //             }, error: (error) {
      //               WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      //                 context.showErrorToast(error);
      //               });
      //             });
      //           }),
      //       SizedBox(
      //         height: edge,
      //       )
      //     ],
      //   );
      //   break;

      default:
        stepContent = Container();
    }

    return  Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: edge),
        child: stepContent,
      ),
    );
  }
}
