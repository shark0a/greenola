import 'package:flutter/widgets.dart';
import 'package:greenola/app/core/Services/local_service/local_service.dart';
import 'package:greenola/app/core/utils/helper/app_constant.dart';

class AppSettingsProvider extends ChangeNotifier {
  final LocaleService _localeService;

  Locale _locale = const Locale(AppConstants.defaultLanguageCode);
  bool _initialized = false;

  AppSettingsProvider(this._localeService) {
    _initLocale();
  }

  Locale get locale => _locale;
  bool get initialized => _initialized;

  Future<void> _initLocale() async {
    final savedLang = _localeService.getSavedLanguage();

    if (savedLang != null) {
      _locale = _localeService.createLocale(savedLang);
    } else {
      _locale = _localeService.getSystemLocale();
    }

    _initialized = true;
    notifyListeners();
  }

  Future<void> toggleLocale() async {
    final newLocale = _locale.languageCode == AppConstants.defaultLanguageCode
        ? const Locale(
            AppConstants.arabicLanguageCode,
            AppConstants.arabicCountryCode,
          )
        : const Locale(
            AppConstants.defaultLanguageCode,
            AppConstants.defaultCountryCode,
          );

    await _localeService.saveLocale(newLocale);
    _locale = newLocale;
    notifyListeners();
  }
}
