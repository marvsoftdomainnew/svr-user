import 'package:flutter/material.dart';
import 'package:svr/models/response/remove_cart_item_response.dart';
import 'package:svr/repositories/remove_cart_item_repo.dart';
import 'package:svr/viewmodels/cart_item_list_controller.dart';

class RemoveCartItemController extends ChangeNotifier {
  final RemoveCartItemRepo _repo = RemoveCartItemRepo();

  bool isLoading = false;
  String responseMessage = '';

  Future<bool> removeItem(String productId) async {
    try {
      isLoading = true;
      notifyListeners();

      final response = await _repo.removeFromCart(productId: productId);
      responseMessage = response.message;
      return response.status;
    } catch (e) {
      responseMessage = 'Failed to remove item.';
      print("RemoveCartItemController Error: $e");
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
