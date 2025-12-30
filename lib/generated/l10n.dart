// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Skip login`
  String get Skiplogin {
    return Intl.message(
      'Skip login',
      name: 'Skiplogin',
      desc: '',
      args: [],
    );
  }

  /// `log in or sign up`
  String get loginorsignup {
    return Intl.message(
      'log in or sign up',
      name: 'loginorsignup',
      desc: '',
      args: [],
    );
  }

  /// `Your phone number`
  String get Yourphonenumber {
    return Intl.message(
      'Your phone number',
      name: 'Yourphonenumber',
      desc: '',
      args: [],
    );
  }

  /// `+966`
  String get countryCode {
    return Intl.message(
      '+966',
      name: 'countryCode',
      desc: '',
      args: [],
    );
  }

  /// `Phone number`
  String get Phonenumber {
    return Intl.message(
      'Phone number',
      name: 'Phonenumber',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get Continue {
    return Intl.message(
      'Continue',
      name: 'Continue',
      desc: '',
      args: [],
    );
  }

  /// `Continue with your account`
  String get Continuewithyouraccount {
    return Intl.message(
      'Continue with your account',
      name: 'Continuewithyouraccount',
      desc: '',
      args: [],
    );
  }

  /// `Didn't received the code? `
  String get Didntreceivedthecode {
    return Intl.message(
      'Didn\'t received the code? ',
      name: 'Didntreceivedthecode',
      desc: '',
      args: [],
    );
  }

  /// `Resend it`
  String get resenIT {
    return Intl.message(
      'Resend it',
      name: 'resenIT',
      desc: '',
      args: [],
    );
  }

  /// `Use the OTP code we sent \nto `
  String get UsetheOTPcodewesentto {
    return Intl.message(
      'Use the OTP code we sent \nto ',
      name: 'UsetheOTPcodewesentto',
      desc: '',
      args: [],
    );
  }

  /// ` to login`
  String get tologin {
    return Intl.message(
      ' to login',
      name: 'tologin',
      desc: '',
      args: [],
    );
  }

  /// `Verify`
  String get Verify {
    return Intl.message(
      'Verify',
      name: 'Verify',
      desc: '',
      args: [],
    );
  }

  /// `Resend Code`
  String get ResendCode {
    return Intl.message(
      'Resend Code',
      name: 'ResendCode',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get Next {
    return Intl.message(
      'Next',
      name: 'Next',
      desc: '',
      args: [],
    );
  }

  /// `Skip`
  String get Skip {
    return Intl.message(
      'Skip',
      name: 'Skip',
      desc: '',
      args: [],
    );
  }

  /// `Get Started`
  String get GetStarted {
    return Intl.message(
      'Get Started',
      name: 'GetStarted',
      desc: '',
      args: [],
    );
  }

  /// `عربي`
  String get langType {
    return Intl.message(
      'عربي',
      name: 'langType',
      desc: '',
      args: [],
    );
  }

  /// `Check Internet Connection`
  String get checkInternetConnection {
    return Intl.message(
      'Check Internet Connection',
      name: 'checkInternetConnection',
      desc: '',
      args: [],
    );
  }

  /// `Sorry, Server Error please try later`
  String get ServerError {
    return Intl.message(
      'Sorry, Server Error please try later',
      name: 'ServerError',
      desc: '',
      args: [],
    );
  }

  /// `Otp is in-valid`
  String get Otpisinvalid {
    return Intl.message(
      'Otp is in-valid',
      name: 'Otpisinvalid',
      desc: '',
      args: [],
    );
  }

  /// `Resned OTP Successfully`
  String get ResnedOTPSuccessfully {
    return Intl.message(
      'Resned OTP Successfully',
      name: 'ResnedOTPSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get Confirm {
    return Intl.message(
      'Confirm',
      name: 'Confirm',
      desc: '',
      args: [],
    );
  }

  /// `Pick Your BirthDay`
  String get PickDayOfbirth {
    return Intl.message(
      'Pick Your BirthDay',
      name: 'PickDayOfbirth',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
