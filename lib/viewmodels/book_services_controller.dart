import 'package:flutter/material.dart';
import 'package:svr/repositories/service_booking_repo.dart';
import '../models/request/services_booking_request.dart';
import '../models/response/services_booking_response.dart';

class ServicesBookingProvider with ChangeNotifier {
  final ServiceBookingRepo _repo = ServiceBookingRepo();

  bool isLoading = false;
  String errorMessage = '';
  ServiceBookingResponse? bookingResponse;

  Future<void> bookService({
    required String serviceId,
    required String payMode,
    required String description,
  }) async {
    isLoading = true;
    errorMessage = '';
    bookingResponse = null;
    notifyListeners();

    try {
      final request = ServicesBookingRequest(
        payMode: payMode,
        description: description,
      );

      // ✅ Call repo method according to updated repo
      bookingResponse = await _repo.bookService(
        serviceId: serviceId,
        request: request,
      );
    } catch (e) {
      errorMessage = 'Failed to book service: $e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
