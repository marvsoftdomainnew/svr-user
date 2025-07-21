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
    print("🧪 Raw bookings received: ${response.data.length}");

    // ✅ First get all bookings
    List<ServiceBooking> all = response.data;

    // ✅ Categorize them
    final active = all
        .where((e) {
          final status = (e.status ?? '').toLowerCase();
          return status != "completed" && status != "cancelled";
        })
        .toList();

    final completed = all
        .where((e) => (e.status ?? '').toLowerCase() == "completed")
        .toList();

    final cancelled = all
        .where((e) => (e.status ?? '').toLowerCase() == "cancelled")
        .toList();

    // ✅ Combine in order: Active → Completed → Cancelled
    _bookedservices = [...active, ...completed, ...cancelled];

    print("✅ Sorted bookings: ${_bookedservices.length}");
    _message = response.message;
  } catch (e) {
    print("🔥 ERROR in BookedServiceListProvider: $e");
    _message = "Failed to load booked services: $e";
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
