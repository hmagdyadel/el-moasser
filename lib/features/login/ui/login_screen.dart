import 'dart:developer';

import 'package:easy_localization/easy_localization.dart' as tr;
import 'package:el_moasser_app/core/helpers/device_utilities.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/language_switcher.dart';
import 'package:el_moasser_app/features/login/logic/login_cubit.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/networking/api_error_handler.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/routing/routes.dart';
import '../../../core/services/navigation_service.dart';
import '../../../core/theming/widgets/error_line.dart';
import '../../../core/theming/widgets/go_button.dart';
import '../../../core/theming/widgets/input_text.dart';
import '../../../core/theming/widgets/line.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../logic/login_state.dart';
import 'widgets/register_bottom_sheet.dart';
import 'widgets/social_media_login.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
   final loginCubit = context.read<LoginCubit>();
   return Scaffold(
      backgroundColor: mainBlueColor,
      body: Stack(
        children: [
          Container(
            width: width.w,
            height: 300.h,
            decoration: const BoxDecoration(
              image: DecorationImage(image: AssetImage(Assets.imagesLoginBackground), fit: BoxFit.cover),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // isConnected ?
                SizedBox(height: context.getSafeAreaHeight(context)),
                //  : SizedBox(height: edge)
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: edge),
                    child: Row(children: [LanguageSwitcher()]),
                  ),
                ),
                SizedBox(height: edge * 0.8),
                TitleText(
                  text: "login".tr(context: context),
                  fontSize: 22,
                  color: whiteColor,
                ),
                SizedBox(height: edge * 0.5),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: edge),
                  child: SizedBox(
                    width: DeviceUtilities().isTablet(context) ? 300.w : 340.w,
                    child: SubTitleText(
                      text: "login_description".tr(context: context),
                      fontSize: 16,
                      color: blue50,
                    ),
                  ),
                ),
              ],
            ),
          ),

          BlocConsumer<LoginCubit, LoginState>(
            buildWhen: (previous, current) => current != previous,
            listenWhen: (previous, current) => current != previous,
            builder: (context, current) {
              return Align(
                alignment: Alignment.bottomCenter,
                child: SingleChildScrollView(
                  child: Container(
                    width: double.infinity,
                    constraints: BoxConstraints(minHeight: MediaQuery.of(context).size.height * 0.78),
                    padding: EdgeInsets.all(edge),
                    decoration: BoxDecoration(
                      color: whiteColor,
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(radiusInput * 2), topRight: Radius.circular(radiusInput * 2)),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(height: edge/2),
                        InputText(
                          title: "phone_or_email".tr(context: context),
                          hint: "enter_email_or_phone".tr(context: context),
                          controller: loginCubit.user,
                          isError: current is EmptyInputLogin && loginCubit.user.text.isEmpty,
                          onChanged: (value) {
                            loginCubit.resetErrorState();
                          },
                        ),
                        if (current is EmptyInputLogin && loginCubit.user.text.isEmpty) ErrorLine(text: "enter_email_or_phone".tr(context: context)),
                        if (current is ErrorLogin && current.error.validations?['username'] != null && loginCubit.user.text.isNotEmpty)
                          ErrorLine(text: current.error.validations!['username']!.first),
                        SizedBox(height: edge * 0.8),
                        InputText(
                          title: "password".tr(context: context),
                          hint: "enter_password".tr(context: context),
                          isPassword: true,
                          controller: loginCubit.password,
                          isError: current is EmptyInputLogin && loginCubit.password.text.isEmpty,
                        ),
                        if (current is EmptyInputLogin && loginCubit.password.text.isEmpty) ErrorLine(text: "password_hint".tr(context: context)),
                        SizedBox(height: edge * 0.6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            GestureDetector(
                              onTap: () {
                                loginCubit.resetErrorState();
                                loginCubit.user.clear();
                                loginCubit.password.clear();
                                context.pushNamed(Routes.forgetPasswordScreen);
                              },
                              child: SubTitleText(
                                text: "forget_password".tr(context: context),
                                fontSize: 16,
                                color: mainBlueColor,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: edge * 2),
                        ValueListenableBuilder<bool>(
                          valueListenable: loginCubit.fieldsNotEmpty,
                          builder: (context, fieldsNotEmpty, _) {
                            return GoButton(
                              fun: fieldsNotEmpty
                                  ? () {
                                      loginCubit.login();
                                    }
                                  : null,
                              titleKey: "login".tr(context: context),
                              // Social sign-in reports through the same loading
                              // state, and used to spin this button instead of
                              // the one that was pressed.
                              loading: current is LoadingLogin &&
                                  loginCubit.loadingMethod == LoginMethod.credentials,
                              btColor: fieldsNotEmpty ? mainBlueColor : blue200,
                            );
                          },
                        ),
                        SizedBox(height: 10),


                        SizedBox(height: edge * 0.9),
                        Row(
                          children: [
                            const Expanded(child: Line()),
                            SizedBox(width: edge),
                            SubTitleText(
                              text: "login_ways".tr(context: context),
                              fontSize: 14,
                              color: blue300,
                            ),
                            SizedBox(width: edge),
                            const Expanded(child: Line()),
                          ],
                        ),
                        SizedBox(height: edge),
                        Row(
                          children: [

                            Expanded(child: GoButton(
                              fun: () {
                                context.pushNamed(Routes.loginAsGuest);
                                loginCubit.user.clear();
                                loginCubit.password.clear();
                              },
                              titleKey: "login_as_guest".tr(context: context),
                              btColor: secBlueColor,
                              textColor: mainBlueColor,
                            ),),
                            SizedBox(width: edge/2.5,),
                            SocialMediaLogin(),
                          ],
                        ),

                        SizedBox(height: context.getSafeAreaHeight(context)/1.5),


                        // check for release mode
                        //  if( kReleaseMode)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SubTitleText(
                              text: "don't_have_account".tr(context: context),
                              color: blue700,
                            ),
                            SizedBox(width: 5.w),
                            GestureDetector(
                              onTap: () {
                                loginCubit.user.clear();
                                loginCubit.password.clear();
                                showRegisterBottomSheet(context);
                              },
                              child: SubTitleText(
                                text: "register".tr(context: context),
                                color: mainBlueColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
            listener: (context, current) {
              current.whenOrNull(
                error: (error) {
                  if (error.code == ResponseCode.notFound) {
                    showRegisterBottomSheet(context);
                  } else {
                    log(error.errorMessage ?? '');
                    context.showErrorToast(error.errorMessage ?? '');
                  }
                },
                success: (data) {
                  if (UserUtilities().userDataForActiveAccount?.isBanned == true) {
                    NavigationService.handleBlockedUser();
                  } else {
                    context.pushNamedAndRemoveUntil(Routes.landingScreen, predicate: false);
                  }
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
