import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/error_line.dart';
import '../../../../core/theming/widgets/input_text.dart';
import '../../../../core/theming/widgets/profile_image_with_border.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../data/models/login_response.dart';
import '../../logic/login_cubit.dart';
import '../../logic/login_state.dart';

class SwitchAccountPassword extends StatelessWidget {
  final UserDataModel accountToBeSwitched;

  const SwitchAccountPassword({super.key, required this.accountToBeSwitched});

  @override
  Widget build(BuildContext context) {
    final loginCubit = context.read<LoginCubit>();
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      padding: EdgeInsets.only(bottom: keyboardHeight),
      child: DraggableScrollableSheet(
        initialChildSize: keyboardHeight > 0 ? 0.8 : 0.5,
        minChildSize: 0.4,
        maxChildSize: 0.9,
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
                          text: "change_account".tr(),
                          color: mainBlueColor,
                          fontSize: 18,
                        ),
                        SizedBox(height: edge * 0.6),
                        Container(
                          margin: EdgeInsets.only(bottom: edge * 0.4),
                          padding: EdgeInsets.all(edge * 0.8),
                          decoration: BoxDecoration(
                            color: blue50,
                            borderRadius: BorderRadius.circular(radius),
                          ),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 60,
                                height: 60,
                                child: ProfileImageWithBorder(
                                  imageUrl:
                                      accountToBeSwitched.profileImage ?? '',
                                  gender: accountToBeSwitched.gender,
                                  userType: accountToBeSwitched.userType,
                                ),
                              ),
                              SizedBox(width: edge * 0.5),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TitleText(
                                    text: UserUtilities.formatName(
                                      accountToBeSwitched.firstName,
                                      accountToBeSwitched.lastName,
                                      fullName: accountToBeSwitched.fullName,
                                    ),
                                    fontSize: 20,
                                    color: blue800,
                                  ),
                                  SubTitleText(
                                    text:
                                        accountToBeSwitched.grade?.descriptions
                                            ?.getNameByContext(context) ??
                                        '',
                                    fontSize: 18,
                                    color: blue600,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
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
                                SizedBox(height: edge),
                                GoButton(
                                  fun: () {
                                    loginCubit.login(
                                      optionalUsername:
                                          accountToBeSwitched.phoneNumber ??
                                          accountToBeSwitched.email ??
                                          "01125516481",
                                    );
                                  },
                                  titleKey: "login".tr(context: context),
                                  loading: current is LoadingLogin,
                                  btColor: mainBlueColor,
                                ),
                                SizedBox(height: edge),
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
