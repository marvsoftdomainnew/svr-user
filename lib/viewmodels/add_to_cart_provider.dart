import 'package:flutter/material.dart';
import 'package:svr/models/response/add_to_cart_reponse.dart';
import 'package:svr/repositories/add_to_cart_repo.dart';

class AddToCartController with ChangeNotifier {
  final AddToCartRepo _repo = AddToCartRepo();

  bool _isLoading = false;
  String _message = '';
  AddToCartResponse? _response;

  bool get isLoading => _isLoading;
  String get message => _message;

  Future<bool> addToCart(String productId) async {
    _isLoading = true;
    _message = '';
    notifyListeners();

    try {
      _response = await _repo.addtocart(
        productId: productId,
      );
      _message = _response?.message ?? "Unknown response";
      return _response?.status ?? false;
    } catch (e) {
      _message = "Something went wrong: $e";
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
