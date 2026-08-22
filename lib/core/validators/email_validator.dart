class EmailValidator {
  static final emailRegex = RegExp(r'^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,7}$');

  static List<String> validate(String email, {bool isOptional = true}) {
    final errors = <String>[];

    if (email.isEmpty) {
      if (!isOptional) {
        errors.add("email_hint");
      }
      return errors;
    }

    if (!emailRegex.hasMatch(email)) {
      errors.add("email_hint_error");
    }

    return errors;
  }

  static bool isValid(String email) {
    return email.isEmpty || emailRegex.hasMatch(email);
  }
}