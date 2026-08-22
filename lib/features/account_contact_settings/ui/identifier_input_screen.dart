// features/account_contact_settings/ui/identifier_input_screen.dart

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

class IdentifierInputScreen extends StatefulWidget {
  const IdentifierInputScreen({super.key});

  @override
  State<IdentifierInputScreen> createState() => _IdentifierInputScreenState();
}

class _IdentifierInputScreenState extends State<IdentifierInputScreen> {
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    context.read<AccountContactSettingsCubit>().identifier.clear();
    context.read<AccountContactSettingsCubit>().resetState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AccountContactSettingsCubit>();
    final locale = context.locale;

    return BlocListener<
      AccountContactSettingsCubit,
      AccountContactSettingsState
    >(
      listener: (context, state) {
        state.whenOrNull(
          // OTP sent → navigate to OTP screen
          otpSent: () {
            context.pushNamed(
              Routes.accountContactOtpScreen,
              arguments: context
                  .read<AccountContactSettingsCubit>(), // pass the instance
            );
          },
          error: (message, _) {
            context.showErrorToast(message);
          },
        );
      },
      child: PopScope(
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) {
            context.read<AccountContactSettingsCubit>().resetState();
          }
        },
        child: Scaffold(
          resizeToAvoidBottomInset: true,
          key: ValueKey(locale.languageCode),
          appBar: InnerAppBar(
            title: cubit.flowType.appBarTitleKey.tr(),
            backGroundColor: whiteColor,
            backBt: true,
          ),
          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: edge),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10),
                      SubTitleText(
                        text: cubit.flowType.descriptionKey.tr(),
                        color: blue600,
                        align: TextAlign.start,
                      ),
                      SizedBox(height: edge),
                      BlocBuilder<
                        AccountContactSettingsCubit,
                        AccountContactSettingsState
                      >(
                        buildWhen: (_, current) => current.maybeWhen(
                          validationErrors: (_) => true,
                          initial: () => true,
                          orElse: () => false,
                        ),
                        builder: (context, state) {
                          final errorMsg = state.maybeWhen(
                            validationErrors: (errors) =>
                                errors.firstOrNull?.tr(),
                            orElse: () => null,
                          );
                          return InputText(
                            title: cubit.flowType.inputTitleKey.tr(),
                            hint: cubit.flowType.inputHintKey.tr(),
                            controller: cubit.identifier,
                            keyboardType: cubit.flowType.keyboardType,
                            onChanged: cubit.onIdentifierChanged,
                            textInputAction: TextInputAction.done,
                            errorMessage: errorMsg,
                            isError: errorMsg != null,
                            maxLength: cubit.flowType.isEmailFlow ? 100 : 11,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              _BottomButton(
                // verifyPhone calls submitIdentifier (sends OTP directly)
                // updatePhone/updateEmail calls submitNewIdentifier (password + new value)
                onTap: () => cubit.flowType == FlowType.verifyPhone
                    ? cubit.submitIdentifier()
                    : cubit.submitNewIdentifier(),
                label: 'continue'.tr(),
              ),
            ],
          ),
        ),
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
            bottom: MediaQuery.of(context).viewInsets.bottom > 0
                ? edge
                : MediaQuery.of(context).padding.bottom + edge,
          ),
          child: GoButton(
            fun: isLoading ? () {} : onTap,
            titleKey: label,
            loading: isLoading,
          ),
        );
      },
    );
  }
}
