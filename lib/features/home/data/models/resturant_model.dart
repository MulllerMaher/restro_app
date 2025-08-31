class RestaurantModel {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final List<String> categories;
  final String workingTime;
  final bool pickUp;
  final bool delivery;
  final double rating;
  final String location;
  final String phone;

  RestaurantModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.categories,
    required this.workingTime,
    required this.pickUp,
    required this.delivery,
    required this.rating,
    required this.location,
    required this.phone,
  });

  factory RestaurantModel.fromJson(Map<String, dynamic> json) {
    final categories = (json['categoryId'] as List)
        .map((e) => e['title'] as String)
        .toList();

    return RestaurantModel(
      id: json['_id'],
      title: json['title'],
      description: json['description'],
      imageUrl: json['image']['url'],
      categories: categories,
      workingTime: json['workingTime'],
      pickUp: json['pickUp'],
      delivery: json['delievery'],
      rating: (json['rating'] as num).toDouble(),
      location: json['location'],
      phone: json['phone'],
    );
  }
}
