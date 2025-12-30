class AuthRequestBodyModel {
  final String phone;

  AuthRequestBodyModel({required this.phone});

  Map<String, dynamic> toJson() {
    return {"phone": phone};
  }
}
