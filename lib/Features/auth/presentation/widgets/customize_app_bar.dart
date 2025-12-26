import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class CustomizeAppBar extends StatelessWidget {
  const CustomizeAppBar({super.key, this.leadingOnTap});
  final void Function()? leadingOnTap;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        GestureDetector(
          onTap: leadingOnTap,
          child: Container(
            width: 40.w,
            height: 40.h,
            decoration: ShapeDecoration(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
                side: BorderSide(
                  width: 1,
                  strokeAlign: 1,
                  color: AppStyles.Used_Borders_dividers_Default,
                ),
              ),
            ),
            child: Center(child: Icon(Icons.arrow_back_ios_new_rounded)),
          ),
        ),
        Image.asset('assets/on_boarding/logo.png'),
        const SizedBox(),
      ],
    );
  }
}
