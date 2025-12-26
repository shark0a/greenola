import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/auth/presentation/manager/auth_provider.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:pinput/pinput.dart';

class CustomizeOtpFileds extends StatelessWidget {
  const CustomizeOtpFileds({super.key, required this.provider});

  final AuthProvider provider;

  @override
  Widget build(BuildContext context) {
    return Pinput(
      onChanged: (value) => provider.isOTPValidate(),
      toolbarEnabled: true,
      preFilledWidget: Container(
        alignment: Alignment.bottomCenter,
        width: 11.w,
        height: 27.h,
        color: AppStyles.scaffoldBG,
        child: Container(
          width: 11.w,
          height: 2.h,
          color: AppStyles.Used_Text_Secondary,
        ),
      ),
      controller: provider.otpController,
      defaultPinTheme: PinTheme(
        width: 57.w,
        height: 56.h,
        textStyle: AppStyles.regular18Bold,

        margin: EdgeInsets.only(right: 16.w),
        decoration: BoxDecoration(
          color: AppStyles.scaffoldBG,
          border: Border.all(
            width: 1.w,
            color: AppStyles.Used_Borders_dividers_Default,
          ),
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    );
  }
}
