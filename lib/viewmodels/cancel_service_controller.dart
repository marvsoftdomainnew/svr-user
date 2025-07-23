import 'package:flutter/material.dart';
import 'package:svr/models/request/cancel_service_request.dart';
import 'package:svr/models/response/cancel_service_response.dart';
import 'package:svr/repositories/cancel_service_repo.dart';

class CancelServiceController with ChangeNotifier {
  final CancelServiceRepo _repo = CancelServiceRepo();

  bool _isLoading = false;
  String _message = '';
  CancelServiceResponse? _response;

  bool get isLoading => _isLoading;
  String get message => _message;
  CancelServiceResponse? get response => _response;

  Future<bool> cancelService({
    required String bookingId, // ← change from int to String
    required String reason,
  }) async {
    _isLoading = true;
    _message = '';
    notifyListeners();

    try {
      final request = CancelServiceRequest(reason: reason);
      final result = await _repo.cancelService(
        bookingId: bookingId, // ← now it's a String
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
