import 'package:flutter/material.dart';
import 'package:greenola/app/core/Services/service_locator.dart';
import 'package:greenola/app/core/utils/cache/shared_pref.dart';
import 'package:greenola/app/core/utils/helper/shared_pref_keys.dart';

class AppSerttingsProvider extends ChangeNotifier {
  AppSerttingsProvider() {
    _initLocal();
  }

  // ===== Language =====
  Locale _locale = const Locale('en', 'US');
  Locale get locale => _locale;
  void _initLocal() {
    _loadLocale();
  }

  Future<void> _loadLocale() async {
    final lang = getIt.get<SharedPref>().getString(SharedPrefKeys.lang);

    if (lang != null) {
      _locale = Locale(lang);
      notifyListeners();
    } else {
      final systemLocale = WidgetsBinding.instance.window.locale;
      if (systemLocale.languageCode == 'ar') {
        _locale = const Locale('ar', 'EG');
      } else {
        _locale = const Locale('en', 'US');
      }
      // Save the selected locale
      await getIt.get<SharedPref>().setString(
        SharedPrefKeys.lang,
        _locale.languageCode,
      );
      notifyListeners();
    }
  }

  Future<void> toggleLocale() async {
    _locale = _locale.languageCode == 'en'
        ? const Locale('ar', 'EG')
        : const Locale('en', 'US');

    await getIt.get<SharedPref>().setString(
      SharedPrefKeys.lang,
      _locale.languageCode,
    );
    notifyListeners();
  }

  // ===== Login =====
  // bool igetItogin = false;
  // Future<void> updateLoginStatus() async {
  //   final savedLogin = getIt<SharedPref>().getBool(SharedPrefKeys.igetItogin);
  //   igetItogin = savedLogin ?? false;
  //   notifyListeners();
  // }
}
