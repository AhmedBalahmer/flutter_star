import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../api/dio_client.dart';
import '../models/user_model.dart';
import 'package:dio/dio.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? user;
  bool loading = false;

  Future<bool> login(String email, String password) async {
    loading = true;
    notifyListeners();

    try {
      final response = await DioClient.dio.post("auth/login", data: {
        "email": email,
        "password": password,
      });

      final data = response.data;

      user = UserModel.fromJson(data["user"]);
      final token = data["token"];

      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString("token", token);

      await DioClient.addToken();

      loading = false;
      notifyListeners();
      return true;
    } on DioException catch (e) {
      loading = false;
      notifyListeners();
      return false;
    }
  }

 Future<bool> register(String name, String email, String password) async {
  loading = true;
  notifyListeners();

  try {
    final response = await DioClient.dio.post("auth/register", data: {
      "name": name,
      "email": email,
      "password": password,
    });

    final data = response.data;
    user = UserModel.fromJson(data["user"]);
    final token = data["token"];

    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("token", token);

    await DioClient.addToken();

    loading = false;
    notifyListeners();
    return true;

  } on DioException catch (e) {
    loading = false;
    notifyListeners();
    return false;
  }
}

  Future logout() async {
    await DioClient.dio.post("auth/logout");

    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove("token");

    DioClient.removeToken();

    user = null;
    notifyListeners();
  }

  Future<bool> loadUserFromToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");

    if (token != null) {
      await DioClient.addToken();
      return true;
    }

    return false;
  }
}