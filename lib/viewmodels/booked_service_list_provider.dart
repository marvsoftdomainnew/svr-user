import 'package:flutter/material.dart';
import 'package:svr/models/response/booked_services_response.dart';
import 'package:svr/repositories/booked_services_repo.dart';

class BookedServiceListProvider with ChangeNotifier {
  final BookedServicesRepo _repo = BookedServicesRepo();

  bool _isLoading = false;
  String _message = '';
  List<ServiceBooking> _bookedservices = [];

  bool get isLoading => _isLoading;
  String get message => _message;
  List<ServiceBooking> get orders => _bookedservices;
  int get orderCount => _bookedservices.length;

  Future<void> fetchOrders() async {
    _isLoading = true;
    _message = '';
    notifyListeners();

    try {
      final response = await _repo.fetchbookedServices();
      _bookedservices = response.data;
      _message = response.message;
    } catch (e) {
      print("🔥 ERROR in BookedServiceProvide: $e");

      _message = "Failed to load Booked Servcies: $e";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearOrders() {
    _bookedservices.clear();
    notifyListeners();
  }
}
