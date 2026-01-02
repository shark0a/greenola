import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class CustomizeAlertButton extends StatelessWidget {
  const CustomizeAlertButton({
    super.key,
    required this.tilte,
    required this.color,
    required this.titlecolor,
    required this.onTap,
    this.borderSidecolor,
  });

  final String tilte;
  final Color color;
  final Color? borderSidecolor;
  final Color titlecolor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
            side: BorderSide(color: borderSidecolor ?? Colors.transparent),
          ),
          color: color,
        ),
        child: Center(
          child: Text(
            tilte,
            style: AppStyles.medium16.copyWith(color: titlecolor),
          ),
        ),
      ),
    );
  }
}
