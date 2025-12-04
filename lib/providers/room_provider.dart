import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../services/api_service.dart';

class RoomProvider extends ChangeNotifier {
  List _rooms = [];
  bool _loading = false;

  List get rooms => _rooms;
  bool get loading => _loading;

  Future<void> fetchRooms() async {
    try {
      _loading = true;
      notifyListeners();

      Response response = await ApiService.dio.get("rooms");

      _rooms = response.data["rooms"];
    } catch (e) {
      print("Fetch Rooms Error: $e");
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}