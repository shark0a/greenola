import 'package:flutter/material.dart';
import 'package:flutter_ruler_picker/flutter_ruler_picker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/tall_weight_widgets/customize_rule_picker.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class CustomizeRuleWithTitle extends StatelessWidget {
  const CustomizeRuleWithTitle({
    super.key,
    required this.title,
    required this.markerS,
    this.controller,
    required this.onValueChanged,
    required this.provider,
    required this.val,
  });

  final String title;
  final String val;
  final String markerS;
  final RulerPickerController? controller;
  final void Function(num) onValueChanged;
  final ProfileCompleteProvider provider;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppStyles.medium16.copyWith(color: AppStyles.default_text),
        ),
        SizedBox(height: 16.h),
        CustomizeRulePicker(
          val: val,
          markerS: markerS,
          controller: controller,
          ranges: [_getRangeForMarker(markerS)],
          onValueChanged: onValueChanged,
        ),
      ],
    );
  }
}

RulerRange _getRangeForMarker(String marker) {
  switch (marker) {
    case 'CM':
      return RulerRange(
        
        begin: 50, end: 250, scale: 1);
    case 'KG':
      return RulerRange(begin: 30, end: 350, scale: 1);
    default:
      return RulerRange(begin: 0, end: 400, scale: 1);
  }
}
