import 'package:flutter/material.dart';
import 'package:svr/models/response/warranty_response.dart';
import 'package:svr/repositories/warrenty_repo.dart';

class WarrantyProvider with ChangeNotifier {
  final WarrentyRepo _repo = WarrentyRepo();

  bool _isLoading = false;
  String _message = '';
  List<DeliveryData> _warranties = [];

  bool get isLoading => _isLoading;
  String get message => _message;
  List<DeliveryData> get warranties => _warranties;
  int get warrantyCount => _warranties.length;

  // Fetch warranties from repo
  Future<void> fetchWarranties() async {
    _isLoading = true;
    _message = '';
    notifyListeners();

    try {
      final response = await _repo.fetchWarrenty();
      _warranties = response.data; // data list from API response
      _message = response.message;
    } catch (e) {
      print("🔥 ERROR in WarrantyProvider: $e");
      _message = "Failed to load warranties: $e";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Clear list if needed
  void clearWarranties() {
    _warranties.clear();
    notifyListeners();
  }
}
