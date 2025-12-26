import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/generated/l10n.dart';

class PrefixFlagAndCountryRow extends StatelessWidget {
  const PrefixFlagAndCountryRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 19.h),
      decoration: ShapeDecoration(
        color: AppStyles.Used_Foreground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset('assets/auth_assets/Flags.png'),
          SizedBox(width: 8.w),
          Text(
            S.of(context).countryCode,
            style: AppStyles.medium12.copyWith(color: AppStyles.default_text),
          ),
        ],
      ),
    );
  }
}
