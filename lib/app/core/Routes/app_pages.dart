import 'package:go_router/go_router.dart';
import 'package:greenola/Features/Home/presentation/views/home_screen.dart';
import 'package:greenola/Features/Splash/controllers/splash_screen_provider.dart';
import 'package:greenola/Features/Splash/views/splash_screen.dart';
import 'package:greenola/Features/auth/presentation/manager/auth_provider.dart';
import 'package:greenola/Features/auth/presentation/views/auth_screen.dart';
import 'package:greenola/Features/auth/presentation/views/otp_screen.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/views/activity_screen.dart';
import 'package:greenola/Features/profileComplete/presentation/views/allergens_screen.dart';
import 'package:greenola/Features/profileComplete/presentation/views/personalize_screen.dart';
import 'package:greenola/Features/onBoarding/presentation/manager/on_boarding_proivder.dart';
import 'package:greenola/Features/onBoarding/presentation/views/on_boarding_screen.dart';
import 'package:greenola/Features/profileComplete/presentation/views/tall_weight_screen.dart';
import 'package:greenola/Features/profileComplete/presentation/views/user_calories_screen.dart';
import 'package:greenola/app/core/Routes/app_routes.dart';
import 'package:greenola/app/core/Services/service_locator.dart';
import 'package:provider/provider.dart';

abstract class AppPages {
  static final route = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => ChangeNotifierProvider(
          create: (context) => SplashScreenProvider(context),
          child: const SplashScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.kOnBoardingScreen,
        builder: (context, state) => ChangeNotifierProvider(
          create: (_) => OnBoardingProvider(),
          child: const OnBoardingScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.kAuthScreen,
        builder: (context, state) => ChangeNotifierProvider(
          create: (_) => getIt<AuthProvider>(),
          child: AuthScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.kOtpScreen,
        builder: (context, state) => ChangeNotifierProvider.value(
          value: getIt<AuthProvider>(),
          child: OtpScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.kHomeScreen,
        builder: (context, state) => HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.kPersonalizeScreen,
        builder: (context, state) => ChangeNotifierProvider(
          create: (_) => getIt<ProfileCompleteProvider>(),
          child: PersonalizeScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.kTallWeightScreen,
        builder: (context, state) => ChangeNotifierProvider.value(
          value: getIt<ProfileCompleteProvider>(),
          child: TallWeightScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.kActivityScreen,
        builder: (context, state) => ChangeNotifierProvider.value(
          value: getIt<ProfileCompleteProvider>(),
          child: ActivityScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.kAllergensScreen,
        builder: (context, state) => ChangeNotifierProvider.value(
          value: getIt<ProfileCompleteProvider>(),
          child: AllergensScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.kCaloreisAndMacrosScreen,
        builder: (context, state) => ChangeNotifierProvider.value(
          value: getIt<ProfileCompleteProvider>(),
          child: UserCaloriesScreen(),
        ),
      ),
    ],
  );
}
