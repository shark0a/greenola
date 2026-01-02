class AllergensResponse {
  final int statusCode;
  final String message;
  final List<Allergen> data;

  AllergensResponse({
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory AllergensResponse.fromJson(Map<String, dynamic> json) {
    final List<dynamic> dataList = json['data'] ?? [];
    return AllergensResponse(
      statusCode: json['statusCode'] ?? 500,
      message: json['message'] ?? '',
      data: dataList.map((e) => Allergen.fromJson(e)).toList(),
    );
  }
}

class Allergen {
  final int id;
  final String name;
  final String image;
  final String imageUrl;

  Allergen({
    required this.id,
    required this.name,
    required this.image,
    required this.imageUrl,
  });

  factory Allergen.fromJson(Map<String, dynamic> json) {
    return Allergen(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      imageUrl: json['image_url'],
    );
  }
}
