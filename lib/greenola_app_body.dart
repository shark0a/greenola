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
      routerConfig: AppPages.route,
      title: 'Gereenola',
      debugShowCheckedModeBanner: false,
      localizationsDelegates: [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      locale: context.watch<AppSerttingsProvider>().locale,
      supportedLocales: S.delegate.supportedLocales,
      theme: ThemeData(
        // textTheme: GoogleFonts.ibmPlexSansArabicTextTheme(),
        scaffoldBackgroundColor: AppStyles.scaffoldBG,
      ),
    );
  }
}
