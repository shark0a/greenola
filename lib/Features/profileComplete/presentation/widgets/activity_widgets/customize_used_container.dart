import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/activity_widgets/customize_sub_container.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class CustomizeUsedContainer extends StatelessWidget {
  const CustomizeUsedContainer({
    super.key,
    required this.imageUrl,
    this.containerBg,
    required this.title,
    this.row,
  });
  final String imageUrl;
  final String title;
  final Color? containerBg;
  final bool? row;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
      decoration: ShapeDecoration(
        color: containerBg ?? AppStyles.Used_Foreground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
          side: BorderSide(
            color: containerBg != null
                ? AppStyles.primaryColor
                : Colors.transparent,
          ),
        ),
      ),
      child: row ?? true
          ? Row(
              children: [
                Image.asset(imageUrl),
                SizedBox(width: 12.w),
                Text(
                  title,
                  style: AppStyles.medium14.copyWith(
                    color: AppStyles.default_text,
                  ),
                ),
              ],
            )
          : FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                children: [
                  CustomizeSubContainer(imageUrl: imageUrl),
                  SizedBox(height: 12.h),
                  Text(
                    title,
                    style: AppStyles.medium14.copyWith(
                      color: AppStyles.default_text,
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
