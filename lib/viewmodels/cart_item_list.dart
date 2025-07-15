import 'package:flutter/material.dart';
import 'package:svr/models/response/cart_item_list_response.dart';
import 'package:svr/repositories/cart_item_repo.dart';

class CartItemController extends ChangeNotifier {
  final _repo = CartItemRepo(); // Your repo that fetches list

  List<CartItem> cartItems = [];
  bool isLoading = false;

  Future<void> fetchCartItems() async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await _repo.fetchcartItems();
      cartItems = response.data;
    } catch (e) {
      cartItems = []; 
    } finally {
      isLoading = false;
      notifyListeners(); 
    }
  }
}