import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class CustomizePrimaryButton extends StatelessWidget {
  const CustomizePrimaryButton({
    super.key,
    required this.title,
    this.colorBG,
    this.titleColr,
    this.horizontalPadding,
    this.verticalPadding,
    this.onPressed,
    required this.isactive,
  });
  final String title;
  final Color? colorBG;
  final Color? titleColr;
  final double? horizontalPadding;
  final double? verticalPadding;
  final bool isactive;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        disabledBackgroundColor: AppStyles.Used_Buttons_Disabled,
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding ?? 0,
          vertical: verticalPadding ?? 0,
        ),
        backgroundColor: isactive
            ? colorBG ?? AppStyles.primaryColor
            : AppStyles.Used_Buttons_Disabled,
        elevation: 2,

        animationDuration: Duration(milliseconds: 10),
        shape: RoundedRectangleBorder(
          // side: BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
      onPressed: isactive ? onPressed : null,
      child: Text(
        title,
        style: isactive
            ? AppStyles.medium16.copyWith(color: titleColr)
            : AppStyles.medium16.copyWith(color: AppStyles.Used_Text_Secondary),
      ),
    );
  }
}
