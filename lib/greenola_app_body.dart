import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:greenola/app/core/Provider/app_serttings_provider.dart';
import 'package:greenola/app/core/Routes/app_pages.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/generated/l10n.dart';
import 'package:provider/provider.dart';

class GreenolaAppBody extends StatelessWidget {
  const GreenolaAppBody({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      localizationsDelegates: [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // useInheritedMediaQuery: true,
      locale: context.watch<AppSettingsProvider>().locale,
      // builder: DevicePreview.appBuilder,
      supportedLocales: S.delegate.supportedLocales,
      theme: ThemeData(scaffoldBackgroundColor: AppStyles.scaffoldBG),
      debugShowCheckedModeBanner: false,
      routerConfig: AppPages.route,
    );
  }
}
