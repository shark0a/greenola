class VerifyOtpRequestBodyModel {
  final String phone;
  final int? otp;

  VerifyOtpRequestBodyModel({required this.phone, this.otp});
  Map<String, dynamic> toJson() {
    return {'phone': phone, 'otp': otp};
  }
}
