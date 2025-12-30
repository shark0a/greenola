import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class IdentifyAndSub extends StatelessWidget {
  const IdentifyAndSub({
    super.key,
    required this.title,
    required this.subTitle,
  });
  final String title;
  final String subTitle;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(title, style: AppStyles.medium18),
        SizedBox(height: 8.h),
        Text(subTitle, style: AppStyles.regular16),
      ],
    );
  }
}
