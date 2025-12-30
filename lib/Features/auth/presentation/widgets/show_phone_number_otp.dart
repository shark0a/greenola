import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/generated/l10n.dart';

class ShowPhoneNumberOtp extends StatelessWidget {
  const ShowPhoneNumberOtp({super.key, required this.phonNumber});

  final String phonNumber;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          S.of(context).Continuewithyouraccount,
          style: AppStyles.regular18Bold,
        ),
        SizedBox(height: 16.h),
        SizedBox(
          width: 300.w,
          child: Text.rich(
            textDirection: TextDirection.ltr,
            style: AppStyles.medium16.copyWith(
              color: AppStyles.Used_Text_Secondary,
            ),
            TextSpan(
              children: [
                TextSpan(text: S.of(context).UsetheOTPcodewesentto),
                TextSpan(
                  text: phonNumber,
                  style: AppStyles.medium16.copyWith(
                    color: Color(0xFF181818),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextSpan(text: S.of(context).tologin),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
