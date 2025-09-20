// import 'package:flutter/material.dart';
// import 'package:svrwatersystem/models/request/service_transection_verify_request.dart';
// import 'package:svrwatersystem/models/response/service_transection_verify_response.dart';
// import 'package:svrwatersystem/repositories/service_payment_verify_repo.dart';
//
// class VerifyServicePaymentProvider extends ChangeNotifier {
//   final ServicePaymentVerifyRepo _repo = ServicePaymentVerifyRepo();
//
//   bool _isLoading = false;
//   String _message = '';
//   ServiceTransectionVerifyResponse? _response;
//
//   bool get isLoading => _isLoading;
//   String get message => _message;
//   ServiceTransectionVerifyResponse? get response => _response;
//
//   Future<bool> verifyServicePayment({
//     required String serviceId,
//     required String rzpOrderId,
//     required String rzpPaymentId,
//     required String rzpSignature,
//     required String amount,
//   }) async {
//     try {
//       _isLoading = true;
//       _message = '';
//       notifyListeners();
//
//       // ✅ Build request object
//       final request = ServiceTransectionVerifyRequest(
//         rzpOrderId: rzpOrderId,
//         rzpPaymentId: rzpPaymentId,
//         rzpSignature: rzpSignature,
//         amount: amount,
//       );
//
//       // ✅ Call repository
//       final res = await _repo.verifyServicePayment(
//         bookingId: serviceId,
//         serviceTransectionVerifyRequest: request,
//       );
//
//       if (res.status) {
//         _response = res;
//         _message = res.message;
//         return true;
//       } else {
//         _message = res.message;
//         return false;
//       }
//     } catch (e) {
//       _message = "Something went wrong: $e";
//       return false;
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }
// }



import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:svr/models/request/service_transection_verify_request.dart';
import 'package:svr/models/response/service_transection_verify_response.dart';
import 'package:svr/repositories/service_payment_verify_repo.dart';

class VerifyServicePaymentProvider extends ChangeNotifier {
  final ServicePaymentVerifyRepo _repo = ServicePaymentVerifyRepo();

  bool _isLoading = false;
  String _message = '';
  ServiceTransectionVerifyResponse? _response;

  bool get isLoading => _isLoading;
  String get message => _message;
  ServiceTransectionVerifyResponse? get response => _response;

  /// ✅ Main function to verify service payment
  Future<bool> verifyServicePayment({
    required String serviceId,
    required String rzpOrderId,
    required String rzpPaymentId,
    required String rzpSignature,
    required String amount,
  }) async {
    _isLoading = true;
    _message = '';
    notifyListeners();

    try {
      // Build request payload
      final request = ServiceTransectionVerifyRequest(
        rzpOrderId: rzpOrderId,
        rzpPaymentId: rzpPaymentId,
        rzpSignature: rzpSignature,
        amount: amount,
      );

      // Call repository
      final res = await _repo.verifyServicePayment(
        bookingId: serviceId,
        serviceTransectionVerifyRequest: request,
      );

      // Debug: print full response
      print("DEBUG: Full verification response: ${res.toJson()}");
      print("DEBUG: res.status type: ${res.status.runtimeType}");

      // Ensure status is boolean
      final bool isVerified = res.status == true;

      if (isVerified) {
        _response = res;
        _message = res.message;
        return true;
      } else {
        _message = res.message.isNotEmpty
            ? res.message
            : "Payment verification failed: Unknown reason";
        return false;
      }
    } catch (e, stackTrace) {
      // Improved error handling
      print("ERROR: Payment verification exception: $e");
      print(stackTrace);
      _message = "Something went wrong: $e";
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
