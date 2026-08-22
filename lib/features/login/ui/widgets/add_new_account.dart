import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/error_line.dart';
import '../../../../core/theming/widgets/input_text.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/x_button.dart';
import '../../logic/login_cubit.dart';
import '../../logic/login_state.dart';
import 'register_bottom_sheet.dart';
import 'social_media_login.dart';

class AddNewAccount extends StatelessWidget {
  const AddNewAccount({super.key});

  @override
  Widget build(BuildContext context) {
    final loginCubit = context.read<LoginCubit>();
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      padding: EdgeInsets.only(bottom: keyboardHeight),
      child: DraggableScrollableSheet(
        initialChildSize: keyboardHeight > 0 ? 0.85 : 0.75,
        minChildSize: 0.75,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) {
          return Container(
            padding: EdgeInsets.fromLTRB(edge, edge, edge, edge),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    controller: scrollController,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        XButton(
                          onTap: () {
                            context.pop();
                          },
                        ),
                        SizedBox(height: edge * 0.6),
                        TitleText(
                          text: "add_new_account".tr(),
                          color: mainBlueColor,
                          fontSize: 18,
                        ),
                        SizedBox(height: edge * 0.6),
                        BlocConsumer<LoginCubit, LoginState>(
                          buildWhen: (previous, current) => current != previous,
                          listenWhen: (previous, current) =>
                              current != previous,
                          listener: (context, current) {
                            current.whenOrNull(
                              error: (error) {
                                log(error.errorMessage ?? '');
                                context.showErrorToast(
                                  error.errorMessage ?? '',
                                );
                              },
                              success: (data) async {
                                if (context.mounted) {
                                  context.pushNamedAndRemoveUntil(
                                    Routes.landingScreen,
                                    predicate: false,
                                  );
                                }
                              },
                            );
                          },
                          builder: (context, current) {
                            return Column(
                              children: [
                                InputText(
                                  title: "phone_or_email".tr(context: context),
                                  hint: "enter_email_or_phone".tr(
                                    context: context,
                                  ),
                                  controller: loginCubit.user,
                                  isError:
                                      current is EmptyInputLogin &&
                                      loginCubit.user.text.isEmpty,
                                ),
                                if (current is EmptyInputLogin &&
                                    loginCubit.user.text.isEmpty)
                                  ErrorLine(
                                    text: "enter_email_or_phone".tr(
                                      context: context,
                                    ),
                                  ),
                                if (current is ErrorLogin &&
                                    current.error.validations?['username'] !=
                                        null)
                                  ErrorLine(
                                    text: current
                                        .error
                                        .validations!['username']!
                                        .first,
                                  ),
                                SizedBox(height: edge * 0.8),
                                InputText(
                                  title: "password".tr(context: context),
                                  hint: "enter_password".tr(context: context),
                                  isPassword: true,
                                  controller: loginCubit.password,
                                  isError:
                                      current is EmptyInputLogin &&
                                      loginCubit.password.text.isEmpty,
                                ),
                                if (current is EmptyInputLogin &&
                                    loginCubit.password.text.isEmpty)
                                  ErrorLine(
                                    text: "password_hint".tr(context: context),
                                  ),
                                SizedBox(height: edge * 0.6),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        loginCubit.resetErrorState();
                                        loginCubit.password.clear();
                                        context.pushNamed(
                                          Routes.forgetPasswordScreen,
                                        );
                                      },
                                      child: SubTitleText(
                                        text: "forget_password".tr(
                                          context: context,
                                        ),
                                        fontSize: 16,
                                        color: mainBlueColor,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: edge * 2),
                                // Laid out like the login screen: the social
                                // buttons keep their intrinsic width and the
                                // primary button takes the rest of the row.
                                Row(
                                  children: [
                                    Expanded(
                                      child: GoButton(
                                        fun: () {
                                          loginCubit.login();
                                        },
                                        titleKey: "login".tr(context: context),
                                        // Social sign-in reports through the
                                        // same loading state, and used to spin
                                        // this button instead of the one that
                                        // was pressed.
                                        loading: current is LoadingLogin &&
                                            loginCubit.loadingMethod ==
                                                LoginMethod.credentials,
                                        btColor: mainBlueColor,
                                      ),
                                    ),
                                    SizedBox(width: edge / 2.5),
                                    SocialMediaLogin(),
                                  ],
                                ),
                                SizedBox(height: edge * 2),
                                // check for release mode
                                //  if( kReleaseMode)
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SubTitleText(
                                      text: "don't_have_account".tr(
                                        context: context,
                                      ),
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
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
