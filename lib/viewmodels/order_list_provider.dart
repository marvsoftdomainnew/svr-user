import 'package:flutter/material.dart';
import 'package:svr/models/response/order_list_response.dart';
import 'package:svr/repositories/order_list_repo.dart';

class OrderListProvider with ChangeNotifier {
  final OrderListRepo _repo = OrderListRepo();

  bool _isLoading = false;
  String _message = '';
  List<Order> _orders = [];

  bool get isLoading => _isLoading;
  String get message => _message;
  List<Order> get orders => _orders;
  int get orderCount => _orders.length;

  Future<void> fetchOrders() async {
    _isLoading = true;
    _message = '';
    notifyListeners();

    try {
      final response = await _repo.fetchOrders();
      _orders = response.data;
      _message = response.message;
    } catch (e) {
      print("🔥 ERROR in OrderListProvider: $e");

      _message = "Failed to load orders: $e";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearOrders() {
    _orders.clear();
    notifyListeners();
  }
}
