class ReviewModel {
  final int id;
  final int rating;
  final String comment;
  final String userName;

  ReviewModel({
    required this.id,
    required this.rating,
    required this.comment,
    required this.userName,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json["id"],
      rating: json["rating"],
      comment: json["comment"] ?? "",
      userName: json["user"]["name"],
    );
  }
}