
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:greenola/Features/auth/presentation/manager/auth_provider.dart';
import 'package:greenola/Features/auth/presentation/widgets/auth_phone_number_text_filed.dart';
import 'package:greenola/Features/onBoarding/presentation/widgets/primary_button.dart';
import 'package:greenola/app/core/Routes/app_routes.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/generated/l10n.dart';
import 'package:provider/provider.dart';

class AuthCustomizeFormFiled extends StatelessWidget {
  const AuthCustomizeFormFiled({super.key, required this.authProvider});
  final AuthProvider authProvider;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Row(
          mainAxisAlignment: .center,
          children: [
            Text(S.of(context).loginorsignup, style: AppStyles.regular18),
          ],
        ),
        SizedBox(height: 16.h),
        Text(
          S.of(context).Yourphonenumber,
          style: AppStyles.medium16.copyWith(color: AppStyles.default_text),
        ),
        SizedBox(height: 8.h),
        AuthPhoneNumberTextField(
          focusNode: authProvider.phoneNumberFocusNode,
          controller: authProvider.phoneNumberController,
          validateFunction: authProvider.isValid,
        ),
        SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: Consumer<AuthProvider>(
            builder: (context, value, child) => CustomizePrimaryButton(
              verticalPadding: 16.h,
              isactive: authProvider.isAuthButtonActive,
              title: S.of(context).Continue,
              onPressed: () {
                value.startTimer();
                context.push(
                  AppRoutes.kOtpScreen,

                  extra: value.phoneNumberController.text,
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
