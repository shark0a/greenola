import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

Widget buildMiniCircle({
  required String label,
  required Color bg,
  required Color progress,
  required double value,
  required String title,
}) {
  return Column(
    children: [
      SizedBox(
        height: 64.h,
        width: 64.w,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              height: 64.h,
              width: 64.w,
              child: Transform.rotate(
                angle: 3.14,
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0, end: value),
                  duration: 1500.ms,
                  curve: Curves.easeInOutCubic,
                  builder: (context, animatedValue, child) {
                    return CircularProgressIndicator(
                      value: animatedValue,
                      strokeWidth: 10,
                      backgroundColor: bg,
                      valueColor: AlwaysStoppedAnimation<Color>(progress),
                      strokeCap: StrokeCap.round,
                    );
                  },
                ),
              ),
            ),
            Text(
              label,
              style: AppStyles.medium14.copyWith(
                color: AppStyles.default_text,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
      SizedBox(height: 8.h),
      Text(
        title,
        style: AppStyles.medium14.copyWith(
          color: AppStyles.default_text,
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  );
}
