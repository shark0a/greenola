import 'package:flutter/services.dart';

class LocalPhoneFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String text = newValue.text.replaceAll(RegExp(r'\D'), '');

    // Saudi
    if (text.startsWith('966')) text = text.substring(3);
    if (text.startsWith('05')) text = text.substring(1);
    if (text.startsWith('5') && text.length > 9) text = text.substring(0, 9);

    // Egyptian
    // Egyptian
    if (text.startsWith('01') && text.length > 10) text = text.substring(0, 11);
    if (text.startsWith('1') && text.length > 9) text = text.substring(0, 10);
    if (text.startsWith('20') && text.length > 12) text = text.substring(0, 12);

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
