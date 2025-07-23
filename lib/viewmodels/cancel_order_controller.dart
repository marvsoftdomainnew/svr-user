import 'package:flutter/material.dart';
import 'package:svr/models/request/cancel_order_request.dart';
import 'package:svr/models/response/cancel_order_response.dart';
import 'package:svr/repositories/cancel_order_repo.dart';

class CancelOrderController with ChangeNotifier {
  final CancelOrderRepo _repo = CancelOrderRepo();

  bool _isLoading = false;
  String _message = '';
  CancelOrderResponse? _response;

  bool get isLoading => _isLoading;
  String get message => _message;
  CancelOrderResponse? get response => _response;

  Future<bool> cancelOrder({
    required String OrderId, // ← change from int to String
    required String reason,
  }) async {
    _isLoading = true;
    _message = '';
    notifyListeners();

    try {
      final request = CancelOrderRequest(reason: reason);
      final result = await _repo.cancelOrder(
        orderId: OrderId, // ← now it's a String
        request: request,
      );

      _response = result;
      _message = result.message;
      return result.status;
    } catch (e) {
      _message = "Cancel failed: $e";
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
