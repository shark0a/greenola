class ProfileCompleteResponseModel {
  final int statusCode;
  final int code;
  final String message;
  final CustomerData data;

  ProfileCompleteResponseModel({
    required this.statusCode,
    required this.code,
    required this.message,
    required this.data,
  });

  factory ProfileCompleteResponseModel.fromJson(Map<String, dynamic> json) {
    return ProfileCompleteResponseModel(
      statusCode: json['statusCode'],
      code: json['code'],
      message: json['message'],
      data: CustomerData.fromJson(json['data']),
    );
  }
}

class CustomerData {
  final int id;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? phone;
  final String? referrerCode;
  final String dateOfBirth;
  final int? otp;
  final String? otpExpiresAt;
  final bool status;
  final String? joinedAt;
  final String? height;
  final String? weight;
  final String? targetWeight;
  final String? gender;
  final String? goal;
  final String? activity;
  final int? registerStep;
  final List<dynamic> allergenIds;
  final bool? forceSkip;
  final String? image;
  final String? deviceId;
  final bool? hideAllergenMeals;
  final String? appLang;
  final String? platform;
  final String balance;
  final int? parentId;
  final String? lastLoginAt;
  final String? createdAt;
  final String? updatedAt;
  final String? deletedAt;
  final String? imageUrl;

  CustomerData({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    this.referrerCode,
    required this.dateOfBirth,
    required this.otp,
    required this.otpExpiresAt,
    required this.status,
    required this.joinedAt,
    this.height,
    this.weight,
    this.targetWeight,
    required this.gender,
    this.goal,
    this.activity,
    required this.registerStep,
    required this.allergenIds,
    required this.forceSkip,
    this.image,
    required this.deviceId,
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
  });

  factory CustomerData.fromJson(Map<String, dynamic> json) {
    return CustomerData(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      email: json['email'],
      phone: json['phone'],
      referrerCode: json['referrer_code'],
      dateOfBirth: json['date_of_birth'],
      otp: json['otp'],
      otpExpiresAt: json['otp_expires_at'],
      status: json['status'],
      joinedAt: json['joined_at'],
      height: json['height']?.toString(),
      weight: json['weight']?.toString(),
      targetWeight: json['target_weight']?.toString(),
      gender: json['gender'],
      goal: json['goal'],
      activity: json['activity'],
      registerStep: json['register_step'],
      allergenIds: json['allergen_ids'] ?? [],
      forceSkip: json['force_skip'],
      image: json['image'],
      deviceId: json['device_id'],
      hideAllergenMeals: json['hide_allergen_meals'],
      appLang: json['app_lang'],
      platform: json['platform'],
      balance: json['balance'],
      parentId: json['parent_id'],
      lastLoginAt: json['last_login_at'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      deletedAt: json['deleted_at'],
      imageUrl: json['image_url'],
    );
  }
}
