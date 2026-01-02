import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/profileComplete/domain/repo/profile_complete_repo.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/app/core/Provider/app_serttings_provider.dart';
import 'package:greenola/app/core/Services/local_service/local_service.dart';
import 'package:greenola/app/core/Services/service_locator.dart';
import 'package:greenola/app/core/utils/helper/app_constant.dart';
import 'package:greenola/greenola_app_body.dart';
import 'package:provider/provider.dart';

class GreenolaApp extends StatelessWidget {
  const GreenolaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(
        AppConstants.designWidth,
        AppConstants.designHeight,
      ),

      minTextAdapt: true,
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => AppSettingsProvider(getIt<LocaleService>()),
          ),
          ChangeNotifierProvider(
            lazy: true,
            create: (_) => ProfileCompleteProvider(
              profileCompleteRepo: getIt<ProfileCompleteRepo>(),
            ),
          ),
        ],
        child: const GreenolaAppBody(),
      ),
    );
  }
}
