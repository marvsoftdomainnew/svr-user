import 'package:flutter/material.dart';
import 'package:svr/models/response/free_service_balance_response.dart';

import '../repositories/free_service_balance.dart';

class FreeServiceBalanceController extends ChangeNotifier {
  final FreeServiceBalanceRepo _repo = FreeServiceBalanceRepo();

  FreeServiceBalanceResponse? _balanceResponse;
  FreeServiceBalanceResponse? get balanceResponse => _balanceResponse;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  /// Fetch free service balance from API
  Future<void> fetchBalance() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repo.fetchFreeServiceBalance();
      _balanceResponse = response;
    } catch (e) {
      _errorMessage = e.toString();
      _balanceResponse = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
