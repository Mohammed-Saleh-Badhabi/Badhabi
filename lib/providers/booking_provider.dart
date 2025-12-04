import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class BookingProvider extends ChangeNotifier {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "http://YOUR-IP/api",
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
    ),
  );

  Future<bool> createBooking(Map<String, dynamic> data) async {
    try {
      final response = await _dio.post("/bookings", data: data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      }
      return false;
    } catch (e) {
      debugPrint("BOOKING ERROR: $e");
      return false;
    }
  }
}