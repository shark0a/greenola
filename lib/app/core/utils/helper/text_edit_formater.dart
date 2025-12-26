import 'package:flutter/services.dart';

class SaudiLocalPhoneFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String text = newValue.text;

    // شيل أي حاجة غير أرقام
    text = text.replaceAll(RegExp(r'\D'), '');

    // لو كتب 966 في الأول نشيلها
    if (text.startsWith('966')) {
      text = text.substring(3);
    }

    // لو كتب 05 نخليها 5
    if (text.startsWith('05')) {
      text = text.substring(1);
    }

    // نخلي أقصى طول 9 (5 + 8 أرقام)
    if (text.length > 9) {
      text = text.substring(0, 9);
    }

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
