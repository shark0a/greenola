import 'package:flutter/material.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class CustomizeHeaderText extends StatelessWidget {
  const CustomizeHeaderText({super.key, required this.title, this.fontSize});
  final String title;
  final double? fontSize;
  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: AppStyles.medium16.copyWith(
        color: AppStyles.default_text,
        fontSize: fontSize,
      ),
    );
  }
}
