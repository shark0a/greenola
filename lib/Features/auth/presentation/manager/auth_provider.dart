import 'dart:async';
import 'dart:developer';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:greenola/Features/auth/data/models/auth_request_body_model.dart';
import 'package:greenola/Features/auth/data/models/auth_response_body_model.dart';
import 'package:greenola/Features/auth/data/models/verify_otp_request_body_model.dart';
import 'package:greenola/Features/auth/repo/auth_repo.dart';
import 'package:greenola/Features/profileComplete/data/models/profile_complete_response_model.dart';
import 'package:greenola/app/core/Routes/app_routes.dart';
import 'package:greenola/app/core/Services/service_locator.dart';
import 'package:greenola/app/core/utils/cache/secure_storage.dart';
import 'package:greenola/app/core/utils/cache/shared_pref.dart';
import 'package:greenola/app/core/utils/error/api_error_model.dart';
import 'package:greenola/app/core/utils/helper/app_constant.dart';
import 'package:greenola/app/core/utils/helper/helper_method.dart';
import 'package:greenola/app/core/utils/helper/shared_pref_keys.dart';
import 'package:greenola/app/core/utils/helper/show_snack_bar.dart';
import 'package:greenola/generated/l10n.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider(this._authRepo);

  final FocusNode phoneNumberFocusNode = FocusNode();
  final phoneNumberController = TextEditingController();
  final otpController = TextEditingController();

  bool _isBottomSheetOpen = false;
  bool _isAuthButtonActive = false;
  bool _authFormFieldreadOnly = false;
  bool _authIsLoading = false;
  String _authErrorMessage = '';
  AuthResponseData? _otpData;

  String normalizedPhone = '';
  int secondsRemaining = 60;
  bool _canResend = false;
  Timer? _timer;

  // Getters
  bool get isBottomSheetOpen => _isBottomSheetOpen;
  bool get isAuthButtonActive => _isAuthButtonActive;
  bool get authFormFieldreadOnly => _authFormFieldreadOnly;
  bool get authIsLoading => _authIsLoading;
  bool get canResend => _canResend;
  String get authErrorMessage => _authErrorMessage;
  AuthResponseData? get otpData => _otpData;

  // ========== Bottom Sheet State Management ==========
  void setBottomSheetOpen(bool isOpen) {
    _isBottomSheetOpen = isOpen;
    notifyListeners();
  }

  // ========== Phone Validation ==========
  void isValid() {
    normalizedPhone = HelperMethod.normalizePhone(phoneNumberController.text);
    _isAuthButtonActive = HelperMethod.phoneValidator(normalizedPhone);
    notifyListeners();
  }

  // ========== OTP Validation ==========
  void isOTPValidate() {
    _isAuthOtpButtonActive = HelperMethod.otpValidator(otpController.text);
    notifyListeners();
  }

  void clearOtpController() {
    otpController.clear();
    notifyListeners();
  }

  // ========== Timer Management ==========
  void startTimer() {
    cancelOtpTimer();
    secondsRemaining = 60;
    _canResend = false;
    notifyListeners();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining > 0) {
        secondsRemaining--;
        notifyListeners();
      } else {
        _canResend = true;
        cancelOtpTimer();
        notifyListeners();
      }
    });
  }

  void cancelOtpTimer() {
    _timer?.cancel();
  }

  void resendOTP(BuildContext context) {
    if (_canResend) {
      startTimer();
      loginOrSignUp(context, fromResend: true);
      otpController.clear();
    }
  }

  // ========== Auth Logic ==========
  final AuthRepo _authRepo;
  final sharedPrefer = getIt.get<SharedPref>();
  // ========== loginOrSignUp Screen ==========
  Future<void> loginOrSignUp(
    BuildContext context, {
    bool fromResend = false,
  }) async {
    if (_authIsLoading) return;

    _authIsLoading = true;
    _isAuthButtonActive = false;
    _authFormFieldreadOnly = true;
    _authErrorMessage = '';
    notifyListeners();

    try {
      final result = await _authRepo.loginOrSignUP(
        AuthRequestBodyModel(phone: normalizedPhone),
      );

      _otpData = result.data;
      await sharedPrefer.setString(
        SharedPrefKeys.otpExpiredAt,
        _otpData!.expiresAt.toString(),
      );

      if (!context.mounted) return;

      fromResend
          ? showSuccessSnackBar(context, S.current.ResnedOTPSuccessfully)
          : showSuccessSnackBar(context, result.message);

      startTimer();
      print("otp : ${_otpData?.otp}");
      context.push(AppRoutes.kOtpScreen);
    } on ApiError catch (e) {
      if (!context.mounted) return;
      _authErrorMessage = e.message;
      log("fmessage: ${e.message}");
      log("message: ${e.message}");
      showErrorSnackBar(context, e.message);
    } finally {
      _authIsLoading = false;
      _isAuthButtonActive = true;
      _authFormFieldreadOnly = false;
      notifyListeners();
    }
  }

  // ========== Verfiy OTpp SCreen Logic ==========
  Future<bool> isOtpExpired() async {
    if (_otpData?.expiresAt == null) {
      final expiredAt =
          sharedPrefer.getString(SharedPrefKeys.otpExpiredAt) ?? '';
      final expiryDate = DateTime.parse(expiredAt).toUtc();
      final now = DateTime.now().toUtc();
      if (now.isAfter(expiryDate)) {
        return true;
      }
    }
    final now = DateTime.now().toUtc();
    return now.isAfter(_otpData!.expiresAt);
  }

  bool _isAuthOtpButtonActive = false;
  String _verifyOtpErrMessage = '';
  bool _verifyOtpIsLoading = false;

  ///============= Geterrr methode =================//

  String get verifyErrMessage => _verifyOtpErrMessage;
  bool get isAuthOtpButtonActive => _isAuthOtpButtonActive;
  bool get verifyOtpIsLoading => _verifyOtpIsLoading;

  // ========== Verfiy OTpp SCreen Logic ==========

  Future<void> veryfiyOtp(BuildContext context) async {
    if (_verifyOtpIsLoading) return;

    final otp = int.tryParse(otpController.text);
    _verifyOtpIsLoading = true;
    _verifyOtpErrMessage = '';
    notifyListeners();

    try {
      final secureStorage = getIt<SecureStorageService>();
      final isExpired = await isOtpExpired();
      if (isExpired) {
        if (!context.mounted) return;
        showErrorSnackBar(context, S.current.Otpisinvalid);
        return;
      }

      final result = await _authRepo.verifyOtp(
        VerifyOtpRequestBodyModel(phone: normalizedPhone, otp: otp),
      );

      await secureStorage.saveToken(
        AppConstants.keyCustomToken,
        result.data!.token,
      );
      await secureStorage.saveToken(AppConstants.phoneNumber, normalizedPhone);
      if (!context.mounted) return;

      showSuccessSnackBar(
        context,
        result.message.isNotEmpty
            ? result.message
            : S.current.ResnedOTPSuccessfully,
      );

      switch (result.data?.customer.registerStep ?? 1) {
        case 1:
          context.go(AppRoutes.kPersonalizeScreen);
          break;
        case 2:
          context.go(AppRoutes.kTallWeightScreen);
          break;
        case 3:
          context.go(AppRoutes.kActivityScreen);
          break;
        case 5:
          context.go(AppRoutes.kAllergensScreen);
        default:
          context.go(AppRoutes.kHomeScreen);
      }
    } on ApiError catch (e) {
      if (!context.mounted) return;
      _verifyOtpErrMessage = e.message.replaceAll('[', '').replaceAll(']', '');
      showErrorSnackBar(context, _verifyOtpErrMessage);
    } finally {
      _verifyOtpIsLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    phoneNumberFocusNode.dispose();
    phoneNumberController.dispose();
    otpController.dispose();
    _timer?.cancel();
    log("Auth Provider Disposed");
    super.dispose();
  }
}
