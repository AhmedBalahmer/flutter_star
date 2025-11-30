import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../api/dio_client.dart';
import '../models/place_model.dart';

class PlaceProvider extends ChangeNotifier {
  List<PlaceModel> places = [];
  bool loading = false;
  String errorMessage = "";

  Future<void> fetchPlaces({String? category, String? search}) async {
    loading = true;
    errorMessage = "";
    notifyListeners();

    try {
      await DioClient.addToken();

      final response = await DioClient.dio.get(
        "places",
        queryParameters: {
          if (category != null) "category": category,
          if (search != null && search.isNotEmpty) "search": search,
        },
      );

      
      final List data = response.data["data"];

      places = data.map((p) => PlaceModel.fromJson(p)).toList();
    } on DioException catch (e) {
      errorMessage = e.response?.data.toString() ?? "خطأ غير متوقع";
     
    } catch (e) {
      errorMessage = "خطأ غير معروف";
    
    }

    loading = false;
    notifyListeners();
  }
}