import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class ArchPainter extends CustomPainter {
  final double percentage;
  ArchPainter({required this.percentage});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    final radius = size.width / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final bgPaint = Paint()
      ..color = AppStyles.Used_Foreground
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20.w
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, pi, pi, false, bgPaint);

    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment(-1.0, 0.5),
        end: Alignment(-0.12, -1),
        colors: [Color(0xffFFF8F4), Color(0xff009A44)],
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20.w
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, pi, pi * percentage, false, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
