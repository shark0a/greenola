
class HelperMethod {
  static String normalizeSaudiPhone(String input) {
    String phone = input.replaceAll(RegExp(r'\D'), '');

    if (phone.startsWith('05')) {
      phone = phone.substring(1);
    }

    if (phone.startsWith('5')) {
      phone = '+966$phone';
    }

    if (phone.startsWith('9665')) {
      phone = '+$phone';
    }

    return phone;
  }

  static bool saudiPhoneValidator(String? value) {
    final regex = RegExp(r'^\+9665[0-9]{8}$');
    if (value == null || value.isEmpty) return false;
    return regex.hasMatch(value);
  }

  static bool otpValidator(String? value) {
    if (value == null || value.isEmpty || value.length < 4) return false;
    return true;
  }

  
}
