// import 'package:flutter/material.dart';
// import 'package:svr/Constants/api_constants.dart';
// import 'package:svr/models/request/services_booking_request.dart';
// import 'package:svr/models/response/services_booking_response.dart';
// import 'package:svr/repositories/services_booking_repo.dart';

// class ServicesBookingProvider with ChangeNotifier {
//   final ServicesBookingRepo _repo = ServicesBookingRepo();

//   bool isLoading = false;
//   String errorMessage = '';
//   BookServiceResponse? bookingResponse;

//   Future<void> bookService({
//     required String serviceId,
//     required String description,
//   }) async {
//     isLoading = true;
//     errorMessage = '';
//     bookingResponse = null;
//     notifyListeners();

//     try {
//       final request = BookServiceRequest(description: description);

//       // Update dynamic URL (append serviceId to the base URL)
//       final dynamicUrl = "${ApiConstants.bookserviceurl}/$serviceId";

//       final response = await _repo._dio.post(
//         dynamicUrl,
//         data: request.toJson(),
//       );

//       bookingResponse = BookServiceResponse.fromJson(response.data);
//     } catch (e) {
//       errorMessage = 'Failed to book service: $e';
//     } finally {
//       isLoading = false;
//       notifyListeners();
//     }
//   }
// }

import 'package:flutter/material.dart';
import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/request/services_booking_request.dart';
import 'package:svr/models/response/services_booking_response.dart';
import 'package:svr/repositories/services_booking_repo.dart';

class ServicesBookingProvider with ChangeNotifier {
  final ServicesBookingRepo _repo = ServicesBookingRepo();

  bool isLoading = false;
  String errorMessage = '';
  BookServiceResponse? bookingResponse;

  Future<void> bookService({
    required String serviceId,
    required String description,
  }) async {
    isLoading = true;
    errorMessage = '';
    bookingResponse = null;
    notifyListeners();

    try {
      final request = BookServiceRequest(description: description);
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

// class ServicesBookingProvider with ChangeNotifier {
//   final ServicesBookingRepo _repo = ServicesBookingRepo();

//   bool isLoading = false;
//   String errorMessage = '';
//   BookServiceResponse? bookingResponse;
  // Future<void> bookService({
  //   required String description,
  // }) async {
  //   isLoading = true;
  //   errorMessage = '';
  //   bookingResponse = null;
  //   notifyListeners();

  //   try {
  //     final request = BookServiceRequest(description: description);
  //     bookingResponse = await _repo.bookservice(request);
  //   } catch (e) {
  //     errorMessage = 'Failed to book service: $e';
  //   } finally {
  //     isLoading = false;
  //     notifyListeners();
  //   }
  // }
// }
