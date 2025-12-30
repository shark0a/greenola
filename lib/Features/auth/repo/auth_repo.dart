import 'package:greenola/Features/auth/data/models/auth_request_body_model.dart';
import 'package:greenola/Features/auth/data/models/auth_response_body_model.dart';
import 'package:greenola/Features/auth/data/models/verify_otp_request_body_model.dart';
import 'package:greenola/Features/auth/data/models/verify_otp_response_body_model.dart';

abstract class AuthRepo {
  Future<AuthResponseBodyModel> loginOrSignUP(AuthRequestBodyModel body);
  Future<VerifyOtpResponseBodyModel> verifyOtp(VerifyOtpRequestBodyModel body);
}
