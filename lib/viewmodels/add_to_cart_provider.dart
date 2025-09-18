import 'package:flutter/material.dart';
import 'package:svr/models/response/add_to_cart_reponse.dart';
import 'package:svr/repositories/add_to_cart_repo.dart';

class AddToCartController with ChangeNotifier {
  final AddToCartRepo _repo = AddToCartRepo();

  Set<String> _loadingProductIds = {};
  String _message = '';
  AddToCartResponse? _response;

  bool get isLoading => _loadingProductIds.isNotEmpty;
  String get message => _message;

  bool isProductLoading(String productId) => _loadingProductIds.contains(productId);

  Future<bool> addToCart(String productId) async {
    _loadingProductIds.add(productId);
    _message = '';
    notifyListeners();

    try {
      _response = await _repo.addtocart(productId: productId);
      _message = _response?.message ?? "Unknown response";
      return _response?.status ?? false;
    } catch (e) {
      _message = "Something went wrong: $e";
      return false;
    } finally {
      _loadingProductIds.remove(productId);
      notifyListeners();
    }
  }
}
