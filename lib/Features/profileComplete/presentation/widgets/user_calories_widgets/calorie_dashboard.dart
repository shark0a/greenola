import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/user_calories_widgets/customize_macros_widget.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/user_calories_widgets/data_inside_arch_indicator.dart';
import 'package:greenola/app/widgets/arch_painter.dart';

class CalorieDashboard extends StatelessWidget {
  const CalorieDashboard({
    super.key,
    required this.calories,
    this.totalcalories,
    required this.proteinPresentage,
    required this.carbPresentage,
    required this.fatPresentage,
  });
  final int calories;
  final int? totalcalories;
  final int proteinPresentage;
  final int carbPresentage;
  final int fatPresentage;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 361.w,
      height: 310.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween<double>(
                  begin: 0,
                  end: (calories > 3000 ? 3000 : calories).toDouble(),
                ),

                duration: 1800.ms,

                curve: Curves.easeInOutCubic,
                builder: (context, animatedValue, child) => CustomPaint(
                  size: Size(262.w, 131.h),
                  painter: ArchPainter(percentage: animatedValue / 3000),
                ),
              ).animate().fadeIn(delay: 100.ms),
            ],
          ),
          Positioned(
            top: 58.h,
            left: 0,
            right: 0,
            child: Column(
              mainAxisAlignment: .start,
              children: [
                DataInsideArchIndicator(
                  calories: calories,
                  totalcalories: totalcalories,
                ),
                SizedBox(height: 32.h),
                CustomizeMacrosWidget(
                  proteinPresentage: proteinPresentage,
                  carbPresentage: carbPresentage,
                  fatPresentage: fatPresentage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
