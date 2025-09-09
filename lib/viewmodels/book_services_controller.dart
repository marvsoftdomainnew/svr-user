import 'package:flutter/material.dart';
import 'package:svr/models/request/services_booking_request.dart';
import 'package:svr/models/response/services_booking_response.dart';
import 'package:svr/repositories/service_booking_repo.dart';

class ServicesBookingProvider with ChangeNotifier {
  final ServiceBookingRepo _repo = ServiceBookingRepo();

  bool isLoading = false;
  String errorMessage = '';
  BookServiceResponse? bookingResponse;

  Future<void> bookService({
    required String serviceId,
    required String description,
    required String payMode,
    // String payMode = "cash", // ✅ default rakha online
  }) async {
    isLoading = true;
    errorMessage = '';
    bookingResponse = null;
    notifyListeners();

    try {
      final request = BookServiceRequest(
        payMode: payMode,
        description: description,
      );

      bookingResponse = await _repo.bookservice(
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
