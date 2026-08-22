import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/theming/widgets/go_button.dart';
import '../../../../../core/theming/widgets/input_text.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import '../../../../../core/theming/widgets/x_button.dart';
import '../../../../../generated/assets.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/routing/routes.dart';
import '../../../persons/logic/persons_cubit.dart';
import '../../../persons/logic/persons_state.dart';


void showLogoutToParentBottomSheet(BuildContext context) {
  final personsCubit = context.read<PersonsCubit>();
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    // Pass the cubit from the parent context into the sheet's context
    builder: (_) => BlocProvider.value(
      value: personsCubit,
      child: _LogoutToParentBottomSheet(),
    ),
  );
}

class _LogoutToParentBottomSheet extends StatefulWidget {
  const _LogoutToParentBottomSheet();


  @override
  State<_LogoutToParentBottomSheet> createState() =>
      _LogoutToParentBottomSheetState();
}

class _LogoutToParentBottomSheetState
    extends State<_LogoutToParentBottomSheet> {
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PersonsCubit, PersonsState>(
      listener: (context, state) {
        state.maybeWhen(
          successVerifyPassword: (_) {
            Navigator.of(context).pop();
            UserUtilities().setActAsChild(false);
            UserUtilities().loginData?.childUserData = null;
            context.pushNamedAndRemoveUntil(Routes.landingScreen, predicate: false);
          },
          error: (error) {
            context.showErrorToast(
              error.errorMessage ?? "unknown_error".tr(),
            );
          },
          orElse: () {},
        );
      },
      child: BlocSelector<PersonsCubit, PersonsState, bool>(
        selector: (state) => state.maybeWhen(
          loading: () => true,
          orElse: () => false,
        ),
        builder: (context, isLoading) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(radius * 1.5),
                topRight: Radius.circular(radius * 1.5),
              ),
              child: Container(
                padding: EdgeInsets.all(edge),
                color: whiteColor,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    XButton(
                      onTap: () => context.pop(),
                      iconColor: mainBlueColor,
                    ),
                    SizedBox(height: edge * 0.4),
                    TitleText(
                      text: "logout_to_parent_account".tr(),
                      color: mainRedColor,
                      fontSize: 24,
                    ),
                    SizedBox(height: edge * 0.4),
                    SubTitleText(
                      text: "enter_parent_password_to_logout".tr(),
                      align: TextAlign.start,
                      color: blue800,
                      fontSize: 16,
                    ),
                    SizedBox(height: edge * 1.2),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: InputText(
                            title: "password".tr(),
                            hint: "enter_password".tr(),
                            isPassword: true,
                            controller: _passwordController,
                          ),
                        ),
                        SizedBox(width: edge * 0.5),
                        GoButton.imageOnly(
                          fun: () {},
                          image: SvgPicture.asset(
                            Assets.svgsFingerprint,
                            width: 24,
                            height: 24,
                          ),
                          w: 55,
                          hi: 50,
                          btColor: secBlueColor,
                        ),
                      ],
                    ),
                    SizedBox(height: edge * 1.4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: GoButton(
                            fun: isLoading
                                ? () {}
                                : () {
                              context.read<PersonsCubit>().verifyPassword(
                                _passwordController.text,
                              );
                            },
                            titleKey: isLoading ? "" : "logout".tr(),
                            btColor: mainRedColor,
                            loading: isLoading,
                          ),
                        ),
                        SizedBox(width: edge * 0.4),
                        Expanded(
                          child: GoButton(
                            fun: () => context.pop(),
                            titleKey: "back".tr(),
                            btColor: secBlueColor,
                            textColor: mainBlueColor,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: edge),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}