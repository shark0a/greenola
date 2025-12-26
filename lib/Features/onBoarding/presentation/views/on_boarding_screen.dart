import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/onBoarding/presentation/manager/on_boarding_proivder.dart';
import 'package:greenola/Features/onBoarding/presentation/widgets/on_boarding_last_row.dart';
import 'package:provider/provider.dart';
import 'package:greenola/Features/onBoarding/presentation/widgets/change_language_on_boarding_row.dart';
import 'package:greenola/Features/onBoarding/presentation/widgets/customize_back_ground_container.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<OnBoardingProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: CustomizeBackGroundContainer(
            
            backgroundImageUrl: provider.currentBackground,
            child: SafeArea(
              child: Stack(
                children: [
                  Positioned(
                    top: 16.h,
                    left: 17.w,
                    right: 17.w,
                    child: ChangeLanguageOnBoardingRow(),
                  ),
                  Positioned(
                    bottom: 16.h,
                    left: 17.w,
                    right: 17.w,
                    child: OnBoardingLastRow(provider: provider),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
