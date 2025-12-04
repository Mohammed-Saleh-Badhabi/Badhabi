import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class AuthProvider extends ChangeNotifier {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "http://YOUR-IP/api",
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
    ),
  );

  String? token;
  Map<String, dynamic>? user;

  /// ---------------- REGISTER ----------------
  Future<bool> register(String email, String username, String password) async {
    try {
      final response = await _dio.post(
        "/register",
        data: {
          "email": email,
          "username": username,
          "password": password,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      }

      return false;
    } catch (e) {
      print("REGISTER ERROR: $e");
      return false;
    }
  }

  /// ---------------- LOGIN ----------------
  Future<bool> login(String email, String password) async {
    try {
      final response = await _dio.post(
        "/login",
        data: {
          "email": email,
          "password": password,
        },
      );

      if (response.data["token"] != null) {
        token = response.data["token"];
        user = response.data["user"];

        notifyListeners();
        return true;
      }

      return false;
    } catch (e) {
      print("LOGIN ERROR: $e");
      return false;
    }
  }
}