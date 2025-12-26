enum ApisEndpoint {
  login("/auth/login"),
  resendOtp("/auth/resend-otp"),
  verfiy("/auth/verify");

  final String path;
  const ApisEndpoint(this.path);
}
