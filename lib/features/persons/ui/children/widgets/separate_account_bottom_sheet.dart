import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/theming/widgets/go_button.dart';
import '../../../../../core/theming/widgets/input_text.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import '../../../../../core/theming/widgets/x_button.dart';
import '../../../../../generated/assets.dart';
import '../../../../login/data/models/login_response.dart';
import '../../../logic/persons_cubit.dart';
import '../../../logic/persons_state.dart';

void showSeparateAccountBottomSheet(
    BuildContext context,
    UserDataModel childDetails,
    PersonsCubit cubit,
    ) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    // Pass the cubit from the parent context into the sheet's context
    builder: (_) => BlocProvider.value(
      value: cubit,
      child: _SeparateAccountBottomSheet(childDetails: childDetails),
    ),
  );
}

class _SeparateAccountBottomSheet extends StatefulWidget {
  const _SeparateAccountBottomSheet({required this.childDetails});

  final UserDataModel childDetails;

  @override
  State<_SeparateAccountBottomSheet> createState() =>
      _SeparateAccountBottomSheetState();
}

class _SeparateAccountBottomSheetState
    extends State<_SeparateAccountBottomSheet> {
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
            context.read<PersonsCubit>().unlinkDependents(
              widget.childDetails.id!,
            );
          },
          successSeparateAccount: (_) {
            Navigator.of(context).pop();
            context.pushNamedAndRemoveUntil(Routes.landingScreen, predicate: false);
            context.showSuccessToast("unlink_success_message".tr());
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
          loadingVerifyPassword: () => true,
          loadingSeparateAccount: () => true,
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
                      iconColor: mainRedColor,
                    ),
                    SizedBox(height: edge * 0.4),
                    TitleText(
                      text: "unlink_child_account".tr(),
                      color: mainRedColor,
                      fontSize: 16,
                    ),
                    SizedBox(height: edge * 0.4),
                    SubTitleText(
                      text: "unlink_child_account_hint".tr(),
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
                              context
                                  .read<PersonsCubit>()
                                  .verifyPassword(
                                _passwordController.text.trim(),
                              );
                            },
                            titleKey: isLoading ? "" : "unlink".tr(),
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