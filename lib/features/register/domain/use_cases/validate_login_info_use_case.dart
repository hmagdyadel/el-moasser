

import '../../../../core/validators/email_validator.dart';
import '../../../../core/validators/password_validator.dart';
import '../../../../core/validators/phone_validator.dart';

class ValidateLoginInfoUseCase {
  ValidateLoginInfoUseCase();

  ({bool isValid, List<String> errors, Map<String, String>? data}) execute({
    required String phoneNumber,
    required String email,
    required String password,
    required String confirmPassword,
    required bool isTermsAccepted,
    // Social sign-up: the provider already authenticated the user, so no
    // password is collected and there is nothing to validate here.
    bool isSocialRegister = false,
  }) {
    final errors = <String>[];

    // Validate all fields
    errors.addAll(PhoneValidator.validate(phoneNumber));
    errors.addAll(EmailValidator.validate(email, isOptional: true));

    if (!isSocialRegister) {
      errors.addAll(PasswordValidator.validate(password));

      final confirmError = PasswordValidator.validateConfirmPassword(
        password,
        confirmPassword,
      );
      if (confirmError != null) {
        errors.add(confirmError);
      }
    }

    if (!isTermsAccepted) {
      errors.add("should_accept_term");
    }

    if (errors.isNotEmpty) {
      return (isValid: false, errors: errors, data: null);
    }

    return (
    isValid: true,
    errors: [],
    data: {
      'phoneNumber': phoneNumber,
      'email': email,
      'password': password,
    }
    );
  }
}