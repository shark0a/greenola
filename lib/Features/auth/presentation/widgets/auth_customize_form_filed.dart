import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:greenola/Features/auth/presentation/manager/auth_provider.dart';
import 'package:greenola/Features/auth/presentation/widgets/auth_phone_number_text_filed.dart';
import 'package:greenola/Features/auth/presentation/widgets/customize_loding_indicator.dart';
import 'package:greenola/app/widgets/primary_button.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/generated/l10n.dart';
import 'package:provider/provider.dart';

class AuthCustomizeFormFiled extends StatelessWidget {
  const AuthCustomizeFormFiled({super.key, this.onTextFieldTap});

  final VoidCallback? onTextFieldTap;

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, _) {
        return Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(S.of(context).loginorsignup, style: AppStyles.regular18),
              SizedBox(height: 16.h),
              Text(
                S.of(context).Yourphonenumber,
                style: AppStyles.medium16.copyWith(
                  color: AppStyles.default_text,
                ),
              ),
              SizedBox(height: 8.h),
              AuthPhoneNumberTextField(
                readOnly: authProvider.authFormFieldreadOnly,
                focusNode: authProvider.phoneNumberFocusNode,
                controller: authProvider.phoneNumberController,
                validateFunction: authProvider.isValid,
                onTap: onTextFieldTap,
                autofocus: onTextFieldTap == null,
              ),
              SizedBox(height: 16.h),
              SizedBox(
                width: double.infinity,
                child: authProvider.authIsLoading
                    ? const CustomizeLodingIndicator()
                    : CustomizePrimaryButton(
                        verticalPadding: 16.h,
                        isactive: authProvider.isAuthButtonActive,
                        title: S.of(context).Continue,
                        onPressed: () async {
                          if (!authProvider.authIsLoading) {
                            await authProvider.loginOrSignUp(context);
                            if (!context.mounted) return;
                            context.canPop() ? context.pop() : null;
                          }
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
