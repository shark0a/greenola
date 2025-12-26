import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:greenola/Features/auth/presentation/manager/auth_provider.dart';
import 'package:greenola/Features/auth/presentation/widgets/customize_app_bar.dart';
import 'package:greenola/Features/auth/presentation/widgets/customize_otp_fileds.dart';
import 'package:greenola/Features/auth/presentation/widgets/resend_button.dart';
import 'package:greenola/Features/auth/presentation/widgets/show_phone_number_otp.dart';
import 'package:greenola/Features/onBoarding/presentation/widgets/primary_button.dart';
import 'package:greenola/app/core/Routes/app_routes.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/generated/l10n.dart';
import 'package:provider/provider.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final phonNumber = GoRouterState.of(context).extra as String;
    final provider = context.read<AuthProvider>();
    log('is rebuild');
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              SizedBox(height: 8.h),
              CustomizeAppBar(
                leadingOnTap: () {
                  context.pop();
                  provider.cancelOtpTimer();
                  provider.clearOtpController();
                },
              ),
              SizedBox(height: 56.h),
              ShowPhoneNumberOtp(phonNumber: phonNumber),
              SizedBox(height: 24.h),
              CustomizeOtpFileds(provider: provider),
              SizedBox(height: 24.h),
              Text(
                S.of(context).Didntreceivedthecode,
                style: AppStyles.medium12.copyWith(
                  color: AppStyles.Used_Text_Secondary,
                ),
              ),
              SizedBox(height: 12.h),
              ResendOtpButton(provider: provider),
              Spacer(),
              Consumer<AuthProvider>(
                builder: (context, value, child) => SizedBox(
                  width: double.infinity,
                  child: CustomizePrimaryButton(
                    onPressed: () {
                      context.go(AppRoutes.kHomeScreen);
                    },
                    verticalPadding: 16.h,
                    title: S.of(context).Verify,
                    isactive: provider.isAuthOtpButtonActive,
                  ),
                ),
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}
