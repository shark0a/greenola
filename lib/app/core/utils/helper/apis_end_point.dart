enum ApisEndpoint {
  login("/auth/login"),
  verfiy("/auth/verify-otp"),
  createProfile("/auth/profile"),
  getAllergens("/allergens"),
  getUserCalories("/home/get-calories");

  final String path;
  const ApisEndpoint(this.path);
}
