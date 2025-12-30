class VerifyOtpResponseBodyModel {
  final int statusCode;
  final int? code;
  final String message;
  final OtpResponseData? data;

  VerifyOtpResponseBodyModel({
    required this.statusCode,
    this.code,
    required this.message,
    this.data,
  });

  factory VerifyOtpResponseBodyModel.fromJson(Map<String, dynamic> json) =>
      VerifyOtpResponseBodyModel(
        statusCode: json['statusCode'] ?? 0,
        code: json['code'] ?? 0,
        message: json['message'] ?? '',
        data: json['data'] != null
            ? OtpResponseData.fromJson(json['data'])
            : null,
      );

  Map<String, dynamic> toJson() => {
    'statusCode': statusCode,
    'code': code,
    'message': message,
    'data': data?.toJson(),
  };
}

class OtpResponseData {
  final String token;
  final Customer customer;

  OtpResponseData({required this.token, required this.customer});

  factory OtpResponseData.fromJson(Map<String, dynamic> json) =>
      OtpResponseData(
        token: json['token'] ?? '',
        customer: Customer.fromJson(json['customer']),
      );

  Map<String, dynamic> toJson() => {
    'token': token,
    'customer': customer.toJson(),
  };
}

class Customer {
  final int id;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String phone;
  final String? referrerCode;
  final String? dateOfBirth;
  final int otp;
  final String otpExpiresAt;
  final bool status;
  final String joinedAt;
  final double? height;
  final double? weight;
  final double? targetWeight;
  final String? gender;
  final String? goal;
  final String? activity;
  final int registerStep;
  final List<int> allergenIds;
  final bool forceSkip;
  final String? image;
  final String? deviceId;
  final bool hideAllergenMeals;
  final String appLang;
  final String? platform;
  final String balance;
  final int? parentId;
  final String lastLoginAt;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  final String? imageUrl;
  final bool isSubscribed;
  final bool isExpired;

  Customer({
    required this.id,
    this.firstName,
    this.lastName,
    this.email,
    required this.phone,
    this.referrerCode,
    this.dateOfBirth,
    required this.otp,
    required this.otpExpiresAt,
    required this.status,
    required this.joinedAt,
    this.height,
    this.weight,
    this.targetWeight,
    this.gender,
    this.goal,
    this.activity,
    required this.registerStep,
    required this.allergenIds,
    required this.forceSkip,
    this.image,
    this.deviceId,
    required this.hideAllergenMeals,
    required this.appLang,
    this.platform,
    required this.balance,
    this.parentId,
    required this.lastLoginAt,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    this.imageUrl,
    required this.isSubscribed,
    required this.isExpired,
  });

  factory Customer.fromJson(Map<String, dynamic> json) => Customer(
    id: json['id'],
    firstName: json['first_name'],
    lastName: json['last_name'],
    email: json['email'],
    phone: json['phone'] ?? '',
    referrerCode: json['referrer_code'],
    dateOfBirth: json['date_of_birth'],
    otp: json['otp'] ?? 0,
    otpExpiresAt: json['otp_expires_at'] ?? '',
    status: json['status'] ?? false,
    joinedAt: json['joined_at'] ?? '',
    height: json['height'] != null ? (json['height'] as num).toDouble() : null,
    weight: json['weight'] != null ? (json['weight'] as num).toDouble() : null,
    targetWeight: json['target_weight'] != null
        ? (json['target_weight'] as num).toDouble()
        : null,
    gender: json['gender'],
    goal: json['goal'],
    activity: json['activity'],
    registerStep: json['register_step'] ?? 0,
    allergenIds: List<int>.from(json['allergen_ids'] ?? []),
    forceSkip: json['force_skip'] ?? false,
    image: json['image'],
    deviceId: json['device_id'],
    hideAllergenMeals: json['hide_allergen_meals'] ?? false,
    appLang: json['app_lang'] ?? 'en',
    platform: json['platform'],
    balance: json['balance'] ?? '0.00',
    parentId: json['parent_id'],
    lastLoginAt: json['last_login_at'] ?? '',
    createdAt: json['created_at'] ?? '',
    updatedAt: json['updated_at'] ?? '',
    deletedAt: json['deleted_at'],
    imageUrl: json['image_url'],
    isSubscribed: json['is_subscribed'] ?? false,
    isExpired: json['is_expired'] ?? false,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'first_name': firstName,
    'last_name': lastName,
    'email': email,
    'phone': phone,
    'referrer_code': referrerCode,
    'date_of_birth': dateOfBirth,
    'otp': otp,
    'otp_expires_at': otpExpiresAt,
    'status': status,
    'joined_at': joinedAt,
    'height': height,
    'weight': weight,
    'target_weight': targetWeight,
    'gender': gender,
    'goal': goal,
    'activity': activity,
    'register_step': registerStep,
    'allergen_ids': allergenIds,
    'force_skip': forceSkip,
    'image': image,
    'device_id': deviceId,
    'hide_allergen_meals': hideAllergenMeals,
    'app_lang': appLang,
    'platform': platform,
    'balance': balance,
    'parent_id': parentId,
    'last_login_at': lastLoginAt,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'deleted_at': deletedAt,
    'image_url': imageUrl,
    'is_subscribed': isSubscribed,
    'is_expired': isExpired,
  };
}
