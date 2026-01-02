class UserCaloriesAndMacrosResponse {
  final int statusCode;
  final int code;
  final String message;
  final CaloriesAndMacrosData? data;

  UserCaloriesAndMacrosResponse({
    required this.statusCode,
    required this.code,
    required this.message,
    this.data,
  });

  factory UserCaloriesAndMacrosResponse.fromJson(Map<String, dynamic> json) {
    return UserCaloriesAndMacrosResponse(
      statusCode: json['statusCode'] ?? 500,
      code: json['code'] ?? 0,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? CaloriesAndMacrosData.fromJson(json['data'])
          : null,
    );
  }
}

class CaloriesAndMacrosData {
  final int calories;
  final Macros macros;
  final String goal;
  final int targetWeight;

  CaloriesAndMacrosData({
    required this.calories,
    required this.macros,
    required this.goal,
    required this.targetWeight,
  });

  factory CaloriesAndMacrosData.fromJson(Map<String, dynamic> json) {
    return CaloriesAndMacrosData(
      calories: json['calories'] ?? 0,
      macros: Macros.fromJson(json['macros'] ?? {}),
      goal: json['goal'] ?? '',
      targetWeight: json['target_weight'] ?? 0,
    );
  }
}

class Macros {
  final int protein;
  final int carbs;
  final int fats;

  Macros({required this.protein, required this.carbs, required this.fats});

  factory Macros.fromJson(Map<String, dynamic> json) {
    return Macros(
      protein: json['protein'] ?? 0,
      carbs: json['carbs'] ?? 0,
      fats: json['fats'] ?? 0,
    );
  }
}
