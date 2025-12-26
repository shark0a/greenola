import 'dart:async';
import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:greenola/app/core/utils/helper/helper_method.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider() {
    phoneNumberFocusNode.addListener(_onFocusChange);
  }
  final FocusNode phoneNumberFocusNode = FocusNode();

  bool _shouldShowBottomSheet = false;
  bool _isBottomSheetOpen = false;
  bool _isAuthButtonActive = false;
  bool _isAuthOtpButtonActive = false;

  bool get shouldShowBottomSheet => _shouldShowBottomSheet;
  bool get isBottomSheetOpen => _isBottomSheetOpen;
  bool get isAuthButtonActive => _isAuthButtonActive;
  bool get isAuthOtpButtonActive => _isAuthOtpButtonActive;
  // auth controllers
  final phoneNumberController = TextEditingController();
  void isValid() {
    final normalizedPhone = HelperMethod.normalizeSaudiPhone(
      phoneNumberController.text,
    );

    _isAuthButtonActive = HelperMethod.saudiPhoneValidator(normalizedPhone);

    notifyListeners();
  }

  ///handel appear bottomsheet

  void _onFocusChange() {
    if (phoneNumberFocusNode.hasFocus && !_isBottomSheetOpen) {
      _shouldShowBottomSheet = true;
      notifyListeners();
    }
  }

  void setBottomSheetOpen(bool isOpen) {
    _isBottomSheetOpen = isOpen;
    if (isOpen) {
      _shouldShowBottomSheet = false;
    }
    notifyListeners();
  }

  void hideAuthBottomSheet() {
    _shouldShowBottomSheet = false;
    _isBottomSheetOpen = false;
    phoneNumberFocusNode.unfocus();
    notifyListeners();
  }

  // handle OTP Screens
  final otpController = TextEditingController();
  void clearOtpController() {
    otpController.clear();
    notifyListeners();
  }

  void isOTPValidate() {
    _isAuthOtpButtonActive = HelperMethod.otpValidator(otpController.text);
    notifyListeners();
  }

  // resend Timer
  int secondsRemaining = 60;
  bool _canResend = false;
  bool get canResend => _canResend;
  Timer? _timer;

  void startTimer() {
    print('⏰ Timer Started!'); // 🔍
    cancelOtpTimer();
    secondsRemaining = 60;
    _canResend = false;
    notifyListeners();

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (secondsRemaining > 0) {
        secondsRemaining--;
        print('⏱️ Seconds: $secondsRemaining'); // 🔍
        notifyListeners();
      } else {
        _canResend = true;
        cancelOtpTimer();
        print('✅ Timer Finished!'); // 🔍
        notifyListeners();
      }
    });
  }

  void cancelOtpTimer() {
    _timer?.cancel();
    log("Timer cancle");
  }

  void resendOTP() {
    if (_canResend) {
      startTimer();
    }
  }

  @override
  void dispose() {
    phoneNumberFocusNode.removeListener(_onFocusChange);
    phoneNumberFocusNode.dispose();
    phoneNumberController.dispose();
    _timer?.cancel();
    log("Auth is dispose");
    super.dispose();
  }
}
