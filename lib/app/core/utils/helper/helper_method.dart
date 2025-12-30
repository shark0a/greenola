import 'dart:developer';


class HelperMethod {
  static String normalizePhone(String input) {
    String phone = input.replaceAll(RegExp(r'\D'), ''); 

    if (phone.startsWith('05')) phone = phone.substring(1);
    if (phone.startsWith('5')) phone = '+966$phone';
    if (phone.startsWith('9665')) phone = '+$phone';
    log("input $input");
    if (phone.startsWith('01')) phone = '+2$phone';
    // if (phone.startsWith('1')) phone = '+20$phone';
    if (phone.startsWith('20') && phone.length == 12) phone = '+$phone';

    log("input $phone");
    return phone;
  }

  // Validator for Saudi & Egyptian numbers
  static bool phoneValidator(String? value) {
    if (value == null || value.isEmpty) return false;

    final saudiRegex = RegExp(r'^\+9665[0-9]{8}$');
    final egyptRegex = RegExp(r'^\+20(1[0-9]{9})$');
    log("sa ${saudiRegex.hasMatch(value)}");
    log("eg ${egyptRegex.hasMatch(value)}");
    return saudiRegex.hasMatch(value) || egyptRegex.hasMatch(value);
  }

  // OTP Validator
  static bool otpValidator(String? value) {
    return value != null && value.length >= 4;
  }
}
