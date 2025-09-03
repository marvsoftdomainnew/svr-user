import 'package:flutter/material.dart';
import 'package:svr/models/response/product_sucess_payment_response.dart';
import 'package:svr/repositories/verify_payment_repo.dart';


class VerifyProductPaymentProvider extends ChangeNotifier {
  final RazorpayVerifyRepo _repo = RazorpayVerifyRepo();

  bool _isLoading = false;
  String _message = '';
  RazorpayVerifyResponse? _response;

  bool get isLoading => _isLoading;
  String get message => _message;
  RazorpayVerifyResponse? get response => _response;

  Future<bool> verifyPayment({
    required String orderId,         
    required String rzpOrderId,
    required String rzpPaymentId,
    required String rzpSignature,
    required int amount,
  }) async {
    try {
      _isLoading = true;
      _message = '';
      notifyListeners();

      final res = await _repo.verifyPayment(
        orderId: orderId,            
        rzpOrderId: rzpOrderId,
        rzpPaymentId: rzpPaymentId,
        rzpSignature: rzpSignature,
        amount: amount,
      );

      if (res.status) {
        _response = res;
        _message = res.message;
        return true;
      } else {
        _message = res.message;
        return false;
      }
    } catch (e) {
      _message = "Something went wrong: $e";
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}


// class VerifyProductPaymentProvider extends ChangeNotifier {
//   final RazorpayVerifyRepo _repo = RazorpayVerifyRepo();

//   bool _isLoading = false;
//   String _message = '';
//   RazorpayVerifyResponse? _response;

//   bool get isLoading => _isLoading;
//   String get message => _message;
//   RazorpayVerifyResponse? get response => _response;

//   Future<bool> verifyPayment({
//     required String rzpOrderId,
//     required String rzpPaymentId,
//     required String rzpSignature,
//     required int amount,
//   }) async {
//     try {
//       _isLoading = true;
//       _message = '';
//       notifyListeners();

//       final res = await _repo.verifyPayment(
//         rzpOrderId: rzpOrderId,
//         rzpPaymentId: rzpPaymentId,
//         rzpSignature: rzpSignature,
//         amount: amount,
//       );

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
