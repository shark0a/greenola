enum ApisEndpoint {
  login("/auth/login"),
  verfiy("/auth/verify-otp"),
  createProfile("/auth/profile");

  final String path;
  const ApisEndpoint(this.path);
}
