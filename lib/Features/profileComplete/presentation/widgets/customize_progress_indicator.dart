import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class CustomizeProgressIndicator extends StatelessWidget {
  const CustomizeProgressIndicator({super.key, this.width});
  final double? width;

  @override
  Widget build(BuildContext context) {
    final targetWidth = width ?? 48.w;

    return Container(
      height: 12.h,
      width: double.infinity,
      decoration: ShapeDecoration(
        color: AppStyles.Used_Buttons_Disabled,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.r)),
      ),
      alignment: Alignment.centerLeft,
      child:
          Container(
                height: 12.h,
                width: targetWidth,
                decoration: ShapeDecoration(
                  gradient: LinearGradient(
                    begin: Alignment(1.0, 0.5),
                    end: Alignment(-0.12, 0.5),
                    colors: [Color(0xff009A44), Color(0xffC2E5D2)],
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              )
              // Animation تتحرك من scaleX = 0 لحد scaleX = 1 * targetWidth
              .animate()
              .scaleX(
                alignment: Alignment.bottomLeft,
                begin: 0,
                duration: 850.ms,
                curve: Curves.easeInOut,
              ),
    );
  }
}
