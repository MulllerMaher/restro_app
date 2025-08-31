class FoodModel {
  final String id;
  final String title;
  final String description;
  final double price;
  final String imageUrl;
  final double rating;
  final String categoryId;

  FoodModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.rating,
    required this.categoryId,
  });

  factory FoodModel.fromJson(Map<String, dynamic> json) {
    return FoodModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] as num).toDouble(),
      imageUrl: json['image']?['url'] ?? '', // ✅ ناخد الصورة من object
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      categoryId: json['categoryId'] ?? '',
    );
  }
}
