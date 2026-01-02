import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class DataInsideArchIndicator extends StatelessWidget {
  const DataInsideArchIndicator({
    super.key,
    required this.calories,
    required this.totalcalories,
  });

  final int calories;
  final int? totalcalories;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset("assets/auth_assets/6.png"),
        SizedBox(height: 4.h),

        Text(
          "Calories",
          style: AppStyles.medium14.copyWith(color: AppStyles.default_text),
        ),
        SizedBox(height: 4.h),
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            TweenAnimationBuilder<int>(
              tween: IntTween(begin: 0, end: calories),
              curve: Curves.easeInCirc,
              duration: 1800.ms,
              builder: (context, value, child) => Text(
                '$value',
                style: AppStyles.medium18.copyWith(
                  color: AppStyles.Used_Brand_colors_Caloraies,
                  fontWeight: FontWeight.w900,
                  fontSize: 25.sp,
                ),
              ),
            ),
            SizedBox(width: 4.w),
            Text(
              "kcal",
              style: AppStyles.medium12.copyWith(
                color: AppStyles.Used_Text_Secondary,
              ),
            ),
          ],
        ),
        Text(
          "of ${totalcalories ?? 3000}",
          style: AppStyles.medium12.copyWith(
            color: AppStyles.Used_Text_Secondary,
          ),
        ),
      ],
    );
  }
}
