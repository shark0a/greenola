// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:greenola/Features/onBoarding/presentation/widgets/customize_back_ground_container.dart';
// import 'package:greenola/app/core/Routes/app_routes.dart';
// import 'package:greenola/app/core/utils/helper/app_styles.dart';

// class SplashScreen extends StatelessWidget {
//   const SplashScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     SystemChrome.setSystemUIOverlayStyle(
//       SystemUiOverlayStyle(statusBarIconBrightness: Brightness.light),
//     );
//     return Scaffold(
//       backgroundColor: Colors.transparent,
//       body: CustomizeBackGroundContainer(
//         backgroundImageUrl: 'assets/on_boarding/Launch_Screen_BG.png',
//         child: SafeArea(
//           child: SizedBox.expand(
//             child: Column(
//               children: [
//                 Spacer(),
//                 Image.asset("assets/on_boarding/on_boarding_logo.png")
//                     .animate(
//                       onComplete: (controller) {
//                         controller.toggle();
//                         context.go(AppRoutes.kOnBoardingFirstScreen);
//                       },
//                     )
//                     .fadeIn() // uses `Animate.defaultDuration`
//                     .scale() // inherits duration from fadeIn
//                     .move(delay: 300.ms, duration: 600.ms),
//                 Spacer(),

//                 Text('Version 1.1.1', style: AppStyles.medium16),
//                 SizedBox(height: 8.h),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/Splash/controllers/splash_screen_provider.dart';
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
                    'Version 1.1.1',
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
