import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/features/forget_password/logic/forget_password_cubit.dart';
import 'package:el_moasser_app/features/forget_password/logic/forget_password_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/widgets/error_line.dart';
import '../../../../core/theming/widgets/input_text.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';

class ResetPasswordWidget extends StatefulWidget {
  const ResetPasswordWidget({super.key});

  @override
  State<ResetPasswordWidget> createState() => _ResetPasswordWidgetState();
}

class _ResetPasswordWidgetState extends State<ResetPasswordWidget> {
  late FocusNode _passwordFocusNode;
  late FocusNode _confirmPasswordFocusNode;
  bool _hasInteractedWithPassword = false;
  bool _hasInteractedWithConfirmPassword = false;

  @override
  void initState() {
    super.initState();
    _passwordFocusNode = FocusNode();
    _confirmPasswordFocusNode = FocusNode();
    _passwordFocusNode.addListener(_onPasswordFocusChange);
    _confirmPasswordFocusNode.addListener(_onConfirmPasswordFocusChange);
  }

  void _onPasswordFocusChange() {
    if (_passwordFocusNode.hasFocus && !_hasInteractedWithPassword) {
      setState(() => _hasInteractedWithPassword = true);
    }
  }

  void _onConfirmPasswordFocusChange() {
    if (_confirmPasswordFocusNode.hasFocus && !_hasInteractedWithConfirmPassword) {
      setState(() => _hasInteractedWithConfirmPassword = true);
    }
  }

  @override
  void dispose() {
    _passwordFocusNode.removeListener(_onPasswordFocusChange);
    _confirmPasswordFocusNode.removeListener(_onConfirmPasswordFocusChange);
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ForgetPasswordCubit, ForgetPasswordStates>(
      buildWhen: (previous, current) => current != previous,
      builder: (context, current) {
        final cubit = context.read<ForgetPasswordCubit>();
        final validationStatus = cubit.getPasswordValidationStatus(cubit.passwordController.text);

        // Check if password is completely valid
        final isPasswordValid = validationStatus.values.every((v) => v == true);

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              SubTitleText(
                text: "reset_password_description".tr(),
                color: blue600,
                align: TextAlign.start,
              ),
              SizedBox(height: edge ),

              InputText(
                title: "password".tr(),
                hint: "enter_password".tr(),
                controller: cubit.passwordController,
                isPassword: true,
                focusNode: _passwordFocusNode,
                onChanged: (value) {
                  setState(() => _hasInteractedWithPassword = true);
                  cubit.onPasswordChanged(value);
                },
              ),

              // Show validation indicators only when interacted and NOT valid
              if (_hasInteractedWithPassword && !isPasswordValid)
                Column(
                  children: [
                    "password_length",
                    "password_uppercase",
                    "password_lowercase",
                    "password_number",
                    "password_special",
                  ].map((key) {
                    final isValid = validationStatus[key] ?? false;
                    return ErrorLine(
                      text: key.tr(),
                      textColor: isValid ? mainGreenColor : mainRedColor,
                    );
                  }).toList(),
                ),

              SizedBox(height: edge * 1.2),

              InputText(
                title: "confirm_password".tr(),
                hint: "confirm_password_hint".tr(),
                controller: cubit.confirmPasswordController,
                isPassword: true,
                focusNode: _confirmPasswordFocusNode,
                onChanged: (value) {
                  setState(() => _hasInteractedWithConfirmPassword = true);
                  cubit.onConfirmPasswordChanged(value);
                },
              ),

              // Show confirm password error only when interacted
              if (_hasInteractedWithConfirmPassword)
                    () {
                  final error = cubit.validateConfirmPassword(
                    cubit.passwordController.text,
                    cubit.confirmPasswordController.text,
                  );
                  if (error != null) {
                    return ErrorLine(text: error.tr(), textColor: mainRedColor);
                  }
                  return const SizedBox.shrink();
                }(),
            ],
          ),
        );
      },
    );
  }
}