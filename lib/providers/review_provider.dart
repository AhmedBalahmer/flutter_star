import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../api/dio_client.dart';
import '../models/review_model.dart';

class ReviewProvider extends ChangeNotifier {
  List<ReviewModel> reviews = [];
  bool loading = false;

  Future<void> fetchReviews(int placeId) async {
    loading = true;
    notifyListeners();

    try {
      await DioClient.addToken();

      final response = await DioClient.dio.get("places/$placeId/reviews");

      final List data = response.data["data"];
      reviews = data.map((e) => ReviewModel.fromJson(e)).toList();
    } on DioException catch (e) {
   
    }

    loading = false;
    notifyListeners();
  }

  Future<bool> addReview(int placeId, int rating, String comment) async {
    try {
      await DioClient.addToken();

      final response = await DioClient.dio.post(
        "places/$placeId/reviews",
        data: {
          "rating": rating,
          "comment": comment,
        },
      );

      
      await fetchReviews(placeId);

      return true;
    } on DioException catch (e) {
   
      return false;
    }
  }

  void clearReviews() {
    reviews = [];
    notifyListeners();
  }
}