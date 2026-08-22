
 import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/features/register_teacher/logic/register_teacher_cubit.dart';
import 'package:el_moasser_app/features/register_teacher/logic/register_teacher_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/error_line.dart';
import '../../../../core/theming/widgets/input_text.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/terms_and_conditions.dart';
import '../../../../core/validators/email_validator.dart';
import '../../../../core/validators/phone_validator.dart';

class LoginInformation extends StatefulWidget {
  const LoginInformation({super.key});

  @override
  LoginInformationState createState() => LoginInformationState();
}

 class LoginInformationState extends State<LoginInformation> {

   bool _hasInteractedWithPassword = false;
   bool _hasInteractedWithConfirmPassword = false;
   bool _hasInteractedWithPhone = false;
   late final registerCubit=context.read<RegisterTeacherCubit>();


  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegisterTeacherCubit, RegisterTeacherState>(
      buildWhen: (previous, current) => current != previous,
      listener: (context, state) {
        if (state is ValidationErrors) {
          final errors = state.errors;
            if (errors.any((e) => e.contains("phone"))) {
              _hasInteractedWithPhone = true;
            }
            if (errors.any((e) => e.contains("password"))) {
              _hasInteractedWithPassword = true;
            }
            if (errors.any((e) => e.contains("confirm_password") || e.contains("identical"))) {
              _hasInteractedWithConfirmPassword = true;
            }
        }
      },
      builder: (context, current) {
        final validationStatus = registerCubit.getPasswordValidationStatus();

        // Check if password is completely valid
        final isPasswordValid = validationStatus.values.every((v) => v == true);

        return ListView(
          shrinkWrap: true,
          children: [


            SubTitleText(
              text: "login_information_hint".tr(),
              color: blue600,
              fontSize: 16,
              align: TextAlign.start,
            ),
            SizedBox(height: edge * 1.5),

            // Phone Number
            InputText(
              title: "phone".tr(),
              hint: "phone_hint".tr(),
              keyboardType: TextInputType.number,
              controller: registerCubit.phoneNumber,
           //   focusNode: _phoneFocusNode,
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  PhoneValidator.phoneInputRegex,
                ),
              ],
              onChanged: (value) {
                if (PhoneValidator.isValid(value)) {
                  registerCubit.clearPhoneErrors();
                }
                else{
                 registerCubit.validatePhoneOnBlur();
                }
              },
            ),


            if (_hasInteractedWithPhone)
              _buildFieldErrors(current, "phone"),

            SizedBox(height: edge * 0.8),

            // Email

            InputText(
              title: "email".tr(),
              hint: "email_hint".tr(),
              keyboardType: TextInputType.emailAddress,
              controller: registerCubit.email,
              onChanged: (value) {
                if (value.isEmpty || EmailValidator.isValid(value)) {
                  registerCubit.clearEmailErrors();
                }

              },
            ),
            _buildFieldErrors(current, "email"),

            SizedBox(height: edge * 0.8),

            // Password
            InputText(
              title: "password".tr(),
              hint: "enter_password".tr(),
              controller: registerCubit.password,
              isPassword: true,
             textInputAction: .next,
             // focusNode: _passwordFocusNode,
              onChanged: (value) {
             //   setState(() => _hasInteractedWithPassword = true);
                registerCubit.onPasswordChanged(value);
              },
            ),



            // Show validation indicators only when interacted and NOT valid
            if (_hasInteractedWithPassword && !isPasswordValid)
              Column(
                children:
                    [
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

            SizedBox(height: edge * 0.8),



            // Confirm Password
            InputText(
              title: "confirm_password".tr(),
              hint: "confirm_password".tr(),
              controller: registerCubit.confirmPassword,
              isPassword: true,
            textInputAction: .done,
            //  focusNode: _confirmPasswordFocusNode,
              onChanged: (value) {
                if (value == registerCubit.password.text) {
                  registerCubit.clearConfirmPasswordErrors();
                }
              },
            ),
            // Show confirm password error only when interacted AND not focused
            if (_hasInteractedWithConfirmPassword)
                  () {
                if (current is! ValidationErrors) return const SizedBox.shrink();

                // Look for both "confirm_password" and "identical" error keys
                final errors = current.errors.where(
                        (e) => e.contains("confirm_password") || e.contains("identical")
                );

                if (errors.isEmpty) return const SizedBox.shrink();

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: errors.map((e) => ErrorLine(text: e.tr())).toList(),
                );
              }(),

            SizedBox(height: edge * 0.8),

            // Terms and Conditions
            TermsAndConditions(
              isTermsAccepted: registerCubit.isTermsAccepted,
              color: teacherBlack,
              onChanged: (value) {
                registerCubit.onTermsChanged(value);

              },
            ),


            _buildFieldErrors(current, "should_accept_term"),

            SizedBox(height: 40.h),


          ],
        );
      },
    );
  }


  Widget _buildFieldErrors(RegisterTeacherState state, String fieldPrefix) {
    if (state is! ValidationErrors) {
      return const SizedBox.shrink();
    }
    final errors = state.errors.where((e) => e.contains(fieldPrefix));


    if (errors.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: errors.map((e) => ErrorLine(text: e.tr())).toList(),
    );
  }
}
