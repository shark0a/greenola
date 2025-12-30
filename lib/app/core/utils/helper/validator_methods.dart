class ValidatorMethods {
  static String? nameValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name is required';
    }
    if (value.trim().length < 2) {
      return 'Name must be at least 2 characters';
    }
    return null;
  }

  static String? emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegex.hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? birthdayValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Birthday is required';
    }

    try {
      final date = DateTime.parse(value); // yyyy-MM-dd
      if (date.isAfter(DateTime.now())) {
        return 'Birthday cannot be in the future';
      }
    } catch (_) {
      return 'Enter a valid date (yyyy-MM-dd)';
    }

    return null;
  }
}
