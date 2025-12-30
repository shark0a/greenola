import 'package:flutter/material.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class CustomizeHeaderText extends StatelessWidget {
  const CustomizeHeaderText({
    super.key, required this.title,
  });
final String title;
  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: AppStyles.medium16.copyWith(color: AppStyles.default_text),
    );
  }
}
