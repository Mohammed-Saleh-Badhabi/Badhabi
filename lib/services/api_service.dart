import 'package:dio/dio.dart';

class ApiService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "http://192.168.1.5/api/",
      connectTimeout: const Duration(seconds: 25),
      receiveTimeout: const Duration(seconds: 25),
      headers: {
        "Accept": "application/json",
      },
    ),
  );

  static Dio get dio => _dio;

  static void setToken(String token) {
    _dio.options.headers["Authorization"] = "Bearer $token";
  }
}