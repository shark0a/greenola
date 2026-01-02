import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class CustomizeLodingIndicator extends StatelessWidget {
  const CustomizeLodingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: EdgeInsets.symmetric(vertical: 16.h),
      height: 56,
      decoration: ShapeDecoration(
        color: AppStyles.Used_Buttons_Disabled,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
      child: Center(
        child: CircularProgressIndicator(color: AppStyles.Used_Text_Secondary),
      ),
    );
  }
}
