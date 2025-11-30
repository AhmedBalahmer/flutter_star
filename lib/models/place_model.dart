class PlaceModel {
  final int id;
  final String name;
  final String category;
  final String? description;
  final String? address;
  final String? imageUrl;
  final double avgRating;
  final int ratingCount;

  PlaceModel({
    required this.id,
    required this.name,
    required this.category,
    this.description,
    this.address,
    this.imageUrl,
    required this.avgRating,
    required this.ratingCount,
  });

  factory PlaceModel.fromJson(Map<String, dynamic> json) {
    return PlaceModel(
      id: json["id"],
      name: json["name"],
      category: json["category"],
      description: json["description"],
      address: json["address"],
      imageUrl: json["image_url"],
      avgRating:
          json["avg_rating"] != null ? json["avg_rating"].toDouble() : 0.0,
      ratingCount: json["rating_count"] ?? 0,
    );
  }
}