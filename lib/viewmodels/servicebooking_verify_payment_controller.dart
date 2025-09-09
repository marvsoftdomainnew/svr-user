import 'package:flutter/material.dart';

import '../models/response/service_sucess_payment_response.dart';
import '../repositories/servicebooking_verify_payment_repo.dart';


class ServicebookingVerifyPaymentController extends ChangeNotifier {
  final ServicebookingVerifyPaymentRepo _repo = ServicebookingVerifyPaymentRepo();

  bool _isLoading = false;
  String _message = '';
  ServiceSucessPaymentResponse? _response;

  bool get isLoading => _isLoading;
  String get message => _message;
  ServiceSucessPaymentResponse? get response => _response;

  Future<bool> verifyserciePayment({
    required String bookingId,         
    required String rzpOrderId,
    required String rzpPaymentId,
    required String rzpSignature,
    required int amount,
  }) async {
    try {
      _isLoading = true;
      _message = '';
      notifyListeners();

      final res = await _repo.createserviceTransaction(
        bookingId: bookingId,            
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
