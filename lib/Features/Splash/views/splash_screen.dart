import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/Splash/controllers/splash_screen_provider.dart';
import 'package:greenola/app/core/utils/helper/app_constant.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarIconBrightness: Brightness.light),
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Consumer<SplashScreenProvider>(
        builder: (context, videoProvider, _) {
          final controller = videoProvider.controller;
          return Stack(
            children: [
              Positioned.fill(
                child: FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width: controller.value.size.width.w,
                    height: controller.value.size.height.h,
                    child: VideoPlayer(controller),
                  ),
                ),
              ),
              Positioned(
                bottom: 16.h,
                right: 0,
                left: 0,
                child: SafeArea(
                  child: Text(
                    textAlign: TextAlign.center,
                    AppConstants.appVersion,
                    style: AppStyles.medium16,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
