import 'dart:ui';
import 'package:greenola/app/core/utils/cache/shared_pref.dart';
import 'package:greenola/app/core/utils/helper/app_constant.dart';
import 'package:greenola/app/core/utils/helper/shared_pref_keys.dart';

class LocaleService {
  final SharedPref _sharedPref;

  LocaleService(this._sharedPref);

  String? getSavedLanguage() {
    return _sharedPref.getString(SharedPrefKeys.lang);
  }

  Future<bool> saveLocale(Locale locale) async {
    return await _sharedPref.setString(
      SharedPrefKeys.lang,
      locale.languageCode,
    );
  }

  Locale toggleLocale(Locale currentLocale) {
    return currentLocale.languageCode == AppConstants.defaultLanguageCode
        ? createLocale(AppConstants.arabicLanguageCode)
        : createLocale(AppConstants.defaultLanguageCode);
  }

  Locale getSystemLocale() {
    try {
      final systemLocale = PlatformDispatcher.instance.locale;
      if (systemLocale.languageCode == AppConstants.arabicLanguageCode) {
        return createLocale(AppConstants.arabicLanguageCode);
      }
    } catch (e) {
      print(e.toString());
    }

    return createLocale(AppConstants.defaultLanguageCode);
  }

  Locale createLocale(String languageCode) {
    return languageCode == AppConstants.arabicLanguageCode
        ? const Locale(
            AppConstants.arabicLanguageCode,
            AppConstants.arabicCountryCode,
          )
        : const Locale(
            AppConstants.defaultLanguageCode,
            AppConstants.defaultCountryCode,
          );
  }
}
