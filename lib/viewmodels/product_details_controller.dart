import 'package:flutter/material.dart';
import 'package:svr/models/response/product_details_response.dart';
import 'package:svr/repositories/product_details_repo.dart';

class ProductDetailsController extends ChangeNotifier {
  final ProductDetailsRepo _repo = ProductDetailsRepo();

  bool _isLoading = false;
  String? _errorMessage;
  ProductDetailsData? _productDetails;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  ProductDetailsData? get productDetails => _productDetails;

  Future<void> fetchProductDetails(String productId) async {
    _isLoading = true;
    _errorMessage = null;
    _productDetails = null;
    notifyListeners();

    try {
      final response = await _repo.getProductDetails(productId: productId);

      if (response.status && response.data != null) {
        _productDetails = response.data;
      } else {
        _errorMessage = response.message;
      }
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
