import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:greenola/Features/auth/presentation/manager/auth_provider.dart';
import 'package:greenola/Features/auth/presentation/widgets/customize_loding_indicator.dart';
import 'package:greenola/Features/auth/presentation/widgets/customize_otp_fileds.dart';
import 'package:greenola/Features/auth/presentation/widgets/resend_button.dart';
import 'package:greenola/Features/auth/presentation/widgets/show_phone_number_otp.dart';
import 'package:greenola/Features/profileComplete/presentation/views/activity_screen.dart';
import 'package:greenola/app/widgets/customize_app_bar.dart';
import 'package:greenola/app/widgets/primary_button.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/generated/l10n.dart';
import 'package:provider/provider.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AuthProvider>();
    final String phonNumber = provider.normalizedPhone;
    log('is rebuild');
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(393.w, 56.h),
        child: CustomizeAppBar(
          activeAction: false,
          activeLeading: true,
          leadingOnTap: () {
            context.pop();
            provider.cancelOtpTimer();
            provider.clearOtpController();
          },
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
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
              Selector2<
                AuthProvider,
                AuthProvider,
                ({bool isActive, bool isLoading})
              >(
                selector: (_, provider1, provider2) => (
                  isActive: provider1.isAuthOtpButtonActive,
                  isLoading: provider2.verifyOtpIsLoading,
                ),
                builder: (context, data, child) => data.isLoading
                    ? CustomizeLodingIndicator()
                    : SizedBox(
                        width: double.infinity,
                        child: CustomizePrimaryButton(
                          onPressed: () async {
                            if (!data.isLoading) {
                              await provider.veryfiyOtp(context);
                            }
                          },
                          verticalPadding: 16.h,
                          title: S.of(context).Verify,
                          isactive: data.isActive,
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
