class AllergensRequestBodyModel {
  final String phone;
  final bool hide_allergen_meals;
  final List<int> allergen_ids;

  AllergensRequestBodyModel({
    required this.phone,
    required this.hide_allergen_meals,
    required this.allergen_ids,
  });

  Map<String, dynamic> toJson() {
    return {
      'phone': phone,
      'hide_allergen_meals': hide_allergen_meals,
      'allergen_ids': allergen_ids,
    };
  }
}
