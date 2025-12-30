import 'package:flutter/material.dart';
import 'package:flutter_ruler_picker/flutter_ruler_picker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/tall_weight_widgets/customize_rule_picker.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class CustomizeRuleWithTitle extends StatelessWidget {
  const CustomizeRuleWithTitle({
    super.key,
    required this.title,
    required this.markerS,
    this.controller,
    required this.onValueChanged,
  });

  final String title;
  final String markerS;
  final RulerPickerController? controller;
  final void Function(num) onValueChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          title,
          style: AppStyles.medium16.copyWith(color: AppStyles.default_text),
        ),
        SizedBox(height: 16.h),
        CustomizeRulePicker(
          onValueChanged: onValueChanged,
          markerS: markerS,
          controller: controller,
          ranges: [RulerRange(begin: 0, end: 400, scale: 1)],
        ),
      ],
    );
  }
}
