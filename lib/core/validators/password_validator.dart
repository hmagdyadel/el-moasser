class PasswordValidator {
  static List<String> validate(String password) {
    final errors = <String>[];

    if (password.isEmpty) {
      errors.add("password_hint");
      return errors;
    }

    if (password.length < 8) {
      errors.add("password_length");
    }
    if (!RegExp(r'[A-Z]').hasMatch(password)) {
      errors.add("password_uppercase");
    }
    if (!RegExp(r'[a-z]').hasMatch(password)) {
      errors.add("password_lowercase");
    }
    if (!RegExp(r'[0-9]').hasMatch(password)) {
      errors.add("password_number");
    }
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) {
      errors.add("password_special");
    }

    return errors;
  }

  static Map<String, bool> getValidationStatus(String password) {
    return {
      "password_length": password.length >= 8,
      "password_uppercase": RegExp(r'[A-Z]').hasMatch(password),
      "password_lowercase": RegExp(r'[a-z]').hasMatch(password),
      "password_number": RegExp(r'[0-9]').hasMatch(password),
      "password_special": RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password),
    };
  }

  static bool isValid(String password) {
    return validate(password).isEmpty;
  }

  static String? validateConfirmPassword(String password, String confirmPassword) {
    if (confirmPassword.isEmpty) {
      return "confirm_password_hint";
    }
    if (password != confirmPassword) {
      return "identical_pass";
    }
    return null;
  }
}