import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:greenola/Features/onBoarding/presentation/manager/on_boarding_proivder.dart';
import 'package:greenola/Features/onBoarding/presentation/widgets/customize_transparent_container.dart';
import 'package:greenola/Features/onBoarding/presentation/widgets/primary_button.dart';
import 'package:greenola/app/core/Routes/app_routes.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/generated/l10n.dart';

class OnBoardingLastRow extends StatelessWidget {
  const OnBoardingLastRow({super.key, required this.provider});
  final OnBoardingProvider provider;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        provider.currentIndex < provider.backgrounds.length - 1
            ? Expanded(
                flex: 1,
                child: CustomizeTransparentContainer(
                  onTap: () => context.go(AppRoutes.kAuthScreen),
                  verticalPadding: 16.h,
                  child: Text(
                    S.of(context).Skip,
                    textAlign: TextAlign.center,
                    style: AppStyles.medium16,
                  ),
                ),
              )
            : SizedBox.shrink(),
        SizedBox(width: 12.w),
        Expanded(
          flex: 2,
          child: CustomizePrimaryButton(
            isactive: true,
            verticalPadding: 16.h,
            title: provider.currentIndex < provider.backgrounds.length - 1
                ? S.of(context).Next
                : S.of(context).GetStarted,
            onPressed: () {
              if (provider.currentIndex < provider.backgrounds.length - 1) {
                provider.nextPage();
              } else {
                context.go(AppRoutes.kAuthScreen);
              }
            },
          ),
        ),
      ],
    );
  }
}
