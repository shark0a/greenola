import 'package:flutter/material.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class CustomizeTransparentContainer extends StatelessWidget {
  const CustomizeTransparentContainer({
    super.key,
    required this.child,
    this.verticalPadding,
    this.horizontalPadding,
    this.onTap,
    this.colorBG,
    this.colorBorderSide,
  });
  final Widget child;
  final double? verticalPadding;
  final void Function()? onTap;
  final double? horizontalPadding;
  final Color? colorBG;
  final Color? colorBorderSide;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding ?? 8,
          vertical: verticalPadding ?? 8,
        ),
        decoration: ShapeDecoration(
          color: colorBG ?? Colors.transparent,
          shape: RoundedRectangleBorder(
            side: BorderSide(color: colorBorderSide ?? AppStyles.scaffoldBG),
            borderRadius: BorderRadius.circular(12),
          ),
        ),

        child: child,
      ),
    );
  }
}
