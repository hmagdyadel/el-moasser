import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/features/settings/logic/settings_cubit.dart';
import 'package:el_moasser_app/features/settings/logic/settings_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/error_line.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/input_text.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/inner_app_bar.dart';
import '../data/models/change_password_request.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  late FocusNode _oldPasswordFocusNode;
  late FocusNode _passwordFocusNode;
  late FocusNode _confirmPasswordFocusNode;

  final TextEditingController _oldPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  bool _hasInteractedWithOldPassword = false;
  bool _hasInteractedWithPassword = false;
  bool _hasInteractedWithConfirmPassword = false;

  @override
  void initState() {
    super.initState();
    _oldPasswordFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();
    _confirmPasswordFocusNode = FocusNode();
    _oldPasswordFocusNode.addListener(_onOldPasswordFocusChange);
    _passwordFocusNode.addListener(_onPasswordFocusChange);
    _confirmPasswordFocusNode.addListener(_onConfirmPasswordFocusChange);
  }

  void _onOldPasswordFocusChange() {
    if (_oldPasswordFocusNode.hasFocus && !_hasInteractedWithOldPassword) {
      setState(() => _hasInteractedWithOldPassword = true);
    }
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

  /// Same validation logic as ForgetPasswordCubit.getPasswordValidationStatus
  Map<String, bool> _getPasswordValidationStatus(String password) {
    return {
      "password_length": password.length >= 8,
      "password_uppercase": password.contains(RegExp(r'[A-Z]')),
      "password_lowercase": password.contains(RegExp(r'[a-z]')),
      "password_number": password.contains(RegExp(r'[0-9]')),
      "password_special": password.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]')),
    };
  }

  String? _validateConfirmPassword(String password, String confirmPassword) {
    if (confirmPassword.isEmpty) return "confirm_password_hint";
    if (password != confirmPassword) return "passwords_do_not_match";
    return null;
  }

  bool get _isFormValid {
    final validationStatus = _getPasswordValidationStatus(_newPasswordController.text);
    final isNewPasswordValid = validationStatus.values.every((v) => v == true);
    final confirmError = _validateConfirmPassword(
      _newPasswordController.text,
      _confirmPasswordController.text,
    );
    return _oldPasswordController.text.isNotEmpty &&
        isNewPasswordValid &&
        confirmError == null;
  }

  @override
  void dispose() {
    _oldPasswordFocusNode.removeListener(_onOldPasswordFocusChange);
    _passwordFocusNode.removeListener(_onPasswordFocusChange);
    _confirmPasswordFocusNode.removeListener(_onConfirmPasswordFocusChange);
    _oldPasswordFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final validationStatus = _getPasswordValidationStatus(_newPasswordController.text);
    final isNewPasswordValid = validationStatus.values.every((v) => v == true);
    final confirmError = _validateConfirmPassword(
      _newPasswordController.text,
      _confirmPasswordController.text,
    );

    return BlocListener<SettingsCubit, SettingsStates>(
      listener: (context, state) {
        state.whenOrNull(
          success: (_) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              context.showSuccessToast("password_updated_successfully".tr());
              Future.delayed(const Duration(seconds: 3), () {
                if (context.mounted) context.pop();
              });
            });
          },
          error: (error) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              context.showErrorToast(error);
            });
          },
        );
      },
      child: BlocBuilder<SettingsCubit, SettingsStates>(
        builder: (context, current) {
          final isLoading = current is LoadingSettingsStates;

          return Scaffold(
            appBar: InnerAppBar(
              title: "change_password".tr(),
              backGroundColor: whiteColor,
              backBt: true,
            ),
            body: Padding(
              padding: EdgeInsets.all(edge),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: edge * 0.5),

                    // ── Old Password ──────────────────────────────────────
                    SubTitleText(
                      text: "enter_the_old_password".tr(),
                      fontSize: 16,
                      color: blue800,
                      align: TextAlign.start,
                    ),
                    SizedBox(height: edge * 1.5),
                    InputText(
                      title: "old_password".tr(),
                      hint: "old_password_hint".tr(),
                      controller: _oldPasswordController,
                      isPassword: true,
                      focusNode: _oldPasswordFocusNode,
                      onChanged: (value) {
                        setState(() => _hasInteractedWithOldPassword = true);
                      },
                    ),
                    if (_hasInteractedWithOldPassword &&
                        _oldPasswordController.text.isEmpty)
                      ErrorLine(
                        text: "old_password_hint".tr(),
                        textColor: mainRedColor,
                      ),

                    SizedBox(height: edge * 2),

                    // ── New Password ──────────────────────────────────────
                    SubTitleText(
                      text: "enter_the_new_password".tr(),
                      fontSize: 16,
                      color: blue800,
                      align: TextAlign.start,
                    ),
                    SizedBox(height: edge * 1.3),
                    InputText(
                      title: "new_password".tr(),
                      hint: "new_password_hint".tr(),
                      controller: _newPasswordController,
                      isPassword: true,
                      focusNode: _passwordFocusNode,
                      onChanged: (value) {
                        setState(() => _hasInteractedWithPassword = true);
                      },
                    ),
                    if (_hasInteractedWithPassword && !isNewPasswordValid)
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

                    SizedBox(height: edge * 0.6),

                    // ── Confirm New Password ──────────────────────────────
                    InputText(
                      title: "confirm_password".tr(),
                      hint: "confirm_new_password_hint".tr(),
                      controller: _confirmPasswordController,
                      isPassword: true,
                      focusNode: _confirmPasswordFocusNode,
                      onChanged: (value) {
                        setState(() => _hasInteractedWithConfirmPassword = true);
                      },
                    ),
                    if (_hasInteractedWithConfirmPassword && confirmError != null)
                      ErrorLine(
                        text: confirmError.tr(),
                        textColor: mainRedColor,
                      ),
                  ],
                ),
              ),
            ),
            bottomNavigationBar: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: EdgeInsets.all(edge),
                  child: GoButton(
                    fun: _isFormValid && !isLoading
                        ? () {
                      context.read<SettingsCubit>().changePassword(
                        ChangePasswordRequest(
                          currentPassword: _oldPasswordController.text,
                          newPassword: _newPasswordController.text,
                        ),
                      );
                    }
                        : null,
                    titleKey: "save_changes".tr(),
                    loading: isLoading,
                  ),
                ),
                SizedBox(height: edge),
              ],
            ),
          );
        },
      ),
    );
  }
}