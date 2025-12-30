class TallWeightRequestBody {
  final String phone;
  final String height;
  final String weight;
  final String targetWeight;

  TallWeightRequestBody({
    required this.phone,
    required this.height,
    required this.weight,
    required this.targetWeight,
  });
  Map<String, dynamic> toJson() {
    return {
      'phone': phone,
      'height': height,
      'weight': weight,
      'target_weight': targetWeight,
    };
  }
}
