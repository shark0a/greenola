class AuthResponseBodyModel {
  final int statusCode;
  final int? code;
  final String message;
  final String? errors;
  final AuthResponseData? data;

  AuthResponseBodyModel({
    required this.statusCode,
    required this.message,
    this.code,
    this.errors,
    this.data,
  });

  factory AuthResponseBodyModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseBodyModel(
      statusCode: json['statusCode'],
      code: json['code'],
      message: _parseMessage(json['message']),
      errors: _parseMessage(json['error']),
      data: json['data'] != null
          ? AuthResponseData.fromJson(json['data'])
          : null,
    );
  }

  static String _parseMessage(dynamic message) {
    if (message is List && message.isNotEmpty) {
      return message.first.toString();
    }
    return message?.toString() ?? '';
  }
}

class AuthResponseData {
  final int otp;
  final DateTime expiresAt;

  AuthResponseData({required this.otp, required this.expiresAt});

  factory AuthResponseData.fromJson(Map<String, dynamic> json) {
    return AuthResponseData(
      otp: json['otp'],
      expiresAt: DateTime.parse(json['expires_at']),
    );
  }
}
