import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class CustomizeForgroundContainer extends StatelessWidget {
  const CustomizeForgroundContainer({
    super.key,
    this.icon,
    required this.title,
    this.onTap,
    this.horizontalpadding,
    this.verticalpadding,
  });
  final IconData? icon;
  final String title;
  final void Function()? onTap;
  final double? horizontalpadding;
  final double? verticalpadding;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: horizontalpadding ?? 6.w,
          vertical: 8.h,
        ),
        decoration: ShapeDecoration(
          color: AppStyles.Used_Foreground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        child: Row(
          mainAxisAlignment: .center,

          children: [
            icon != null
                ? Icon(icon, color: AppStyles.default_text)
                : SizedBox.shrink(),
            SizedBox(width: 8.w),
            Text(
              title,
              style: AppStyles.medium12.copyWith(color: AppStyles.default_text),
            ),
          ],
        ),
      ),
    );
  }
}
