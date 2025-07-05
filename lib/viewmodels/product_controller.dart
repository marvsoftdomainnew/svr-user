// lib/providers/product_provider.dart

import 'package:flutter/material.dart';
import 'package:svr/models/response/product_response.dart';
import 'package:svr/repositories/product_repo.dart';

class ProductProvider with ChangeNotifier {
  final ProductRepo _productRepo = ProductRepo();

  bool _isLoading = false;
  String _errorMessage = '';
  List<Product> _productList = [];

  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  List<Product> get productList => _productList;

  Future<void> fetchProducts() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final response = await _productRepo.fetchProducts();
      if (response.status) {
        _productList = response.data;
      } else {
        _errorMessage = response.message;
      }
    } catch (e) {
      _errorMessage = 'No Product Found';
    }

    _isLoading = false;
    notifyListeners();
  }
}
