import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/app/core/Provider/app_serttings_provider.dart';
import 'package:greenola/greenola_app_body.dart';
import 'package:provider/provider.dart';

class GreenolaApp extends StatelessWidget {
  const GreenolaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      builder: (context, child) {
        return MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (context) => AppSerttingsProvider()),
          ],
          child: child,
        );
      },
      child: GreenolaAppBody(),
    );
  }
}
