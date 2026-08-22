// features/account_contact_settings/ui/password_verify_screen.dart

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/inner_app_bar.dart';
import '../../../../core/theming/widgets/input_text.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../data/enums/flow_type.dart';
import '../logic/account_contact_settings_cubit.dart';
import '../logic/account_contact_settings_state.dart';

class PasswordVerifyScreen extends StatefulWidget {
  const PasswordVerifyScreen({super.key});

  @override
  State<PasswordVerifyScreen> createState() => _PasswordVerifyScreenState();
}

class _PasswordVerifyScreenState extends State<PasswordVerifyScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AccountContactSettingsCubit>().resetState();
  }
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AccountContactSettingsCubit>();

    return BlocListener<
      AccountContactSettingsCubit,
      AccountContactSettingsState
    >(
      listener: (context, state) {
        state.whenOrNull(
          // Password verified → go to identifier input screen (reuse same screen)
          passwordVerified: () {
            context.pushNamed(
              Routes.accountContactIdentifierScreen,
              arguments: context.read<AccountContactSettingsCubit>(), // pass the cubit
            );
          },
          error: (message, _) {
            context.showErrorToast(message);
          },
        );
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: InnerAppBar(
          title: cubit.flowType.appBarTitleKey.tr(),
          backGroundColor: whiteColor,
          backBt: true,
        ),
        body: Column(children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: edge),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: edge * 1.5),
                  SubTitleText(
                    text: cubit.flowType.passwordDescriptionKey.tr(),
                    color: blue600,
                    align: TextAlign.start,
                  ),
                  SizedBox(height: edge),
                  InputText(
                    title: 'password'.tr(),
                    hint: 'enter_password'.tr(),
                    controller: cubit.password,
                    obscureText: true,
                    keyboardType: TextInputType.visiblePassword,
                    textInputAction: TextInputAction.done,
                    isPassword: true,
                  ),
                ],
              ),
            ),
          ),
          _BottomButton(
            onTap: () => cubit.submitPassword(),
            label: 'continue'.tr(),
          ),
        ],),

      ),
    );
  }
}

class _BottomButton extends StatelessWidget {
  final VoidCallback onTap;
  final String label;

  const _BottomButton({required this.onTap, required this.label});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<
      AccountContactSettingsCubit,
      AccountContactSettingsState
    >(
      buildWhen: (_, c) => c.maybeWhen(
        loading: () => true,
        loaded: () => true,
        initial: () => true,
        error: (_, _) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        final isLoading = state is Loading;
        return Container(
          padding: EdgeInsets.only(
            left: edge * 1.3,
            right: edge * 1.3,
            top: edge,
            bottom: edge + MediaQuery.of(context).viewInsets.bottom > 0
                ? edge
                : MediaQuery.of(context).padding.bottom + edge,
          ),
          child: GoButton(
            // fun: () => context.pushNamed(
            //   Routes.accountContactIdentifierScreen,
            //   arguments: context.read<AccountContactSettingsCubit>(),
            // ),
           fun: isLoading ? () {} : onTap,
            titleKey: label,
            loading: isLoading,
          ),
        );
      },
    );
  }
}
