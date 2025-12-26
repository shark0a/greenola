import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/auth/presentation/manager/auth_provider.dart';
import 'package:greenola/Features/auth/presentation/widgets/customize_forground_container.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/generated/l10n.dart';
import 'package:provider/provider.dart';

class ResendOtpButton extends StatelessWidget {
  const ResendOtpButton({super.key, required this.provider});

  final AuthProvider provider;

  @override
  Widget build(BuildContext context) {
    return Selector<AuthProvider, int>(
      selector: (context, provider) => provider.secondsRemaining,
      builder: (context, seconds, child) => provider.canResend
          ? SizedBox(
              width: 139.w,
              child: CustomizeForgroundContainer(
                onTap: () {
                  provider.resendOTP();
                },
                icon: Icons.refresh_rounded,
                title: S.of(context).ResendCode,
              ),
            )
          : Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: S.of(context).resenIT,
                    style: AppStyles.medium12.copyWith(
                      color: Color(0xFF181818),
                    ),
                  ),
                  TextSpan(
                    style: AppStyles.medium12.copyWith(
                      color: AppStyles.primaryColor,
                    ),
                    text: ' 00:$seconds',
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
    );
  }
}
