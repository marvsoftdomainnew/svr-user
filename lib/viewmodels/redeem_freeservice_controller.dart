import 'package:flutter/material.dart';
import '../models/response/redeem_freeservice_reponse.dart';
import '../repositories/redeem_freeservice_repo.dart';

class RedeemFreeServiceController extends ChangeNotifier {
  final RedeemFreeServiceRepo _repo = RedeemFreeServiceRepo();

  RedeemFreeserviceReponse? _response;
  RedeemFreeserviceReponse? get response => _response;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  /// Redeem a free service by service ID
  Future<void> redeemService(String serviceId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final res = await _repo.redeemService(id: serviceId);
      _response = res;
    } catch (e) {
      _error = e.toString();
      _response = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Clear previous response and error
  void clear() {
    _response = null;
    _error = null;
    notifyListeners();
  }
}
