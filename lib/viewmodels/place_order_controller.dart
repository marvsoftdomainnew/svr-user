import 'package:flutter/material.dart';
import 'package:svr/models/response/place_order_response.dart';
import 'package:svr/repositories/place_order_repo.dart';

class OrderPlaceController extends ChangeNotifier {
  final OrderPlaceRepo _repo = OrderPlaceRepo();

  bool _isLoading = false;
  String _responseMessage = '';
  OrderPlacedResponse? _orderResponse;

  bool get isLoading => _isLoading;
  String get responseMessage => _responseMessage;
  OrderPlacedResponse? get orderResponse => _orderResponse;

  Future<bool> placeOrder(Map<String, dynamic> requestData) async {
    try {
      _isLoading = true;
      _responseMessage = '';
      notifyListeners();

      final response = await _repo.placeOrder(request: requestData);

      if (response.status) {
        _orderResponse = response;
        _responseMessage = response.message;
        return true;
      } else {
        _responseMessage = response.message;
        return false;
      }
    } catch (e) {
      _responseMessage = 'Something went wrong: $e';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
