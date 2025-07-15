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
    } catch (e, stackTrace) {
      _errorMessage = 'Something went wrong while fetching products.';
      debugPrint("🛑 Error in fetchProducts: $e");
      debugPrintStack(stackTrace: stackTrace);
      _productList = []; // fallback
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Future<void> fetchProducts() async {
  //   _isLoading = true;
  //   _errorMessage = '';
  //   notifyListeners();

  //   try {
  //     final response = await _productRepo.fetchProducts(); // ✅ correct repo call

  //     if (response.status) {
  //       _productList = response.data; // ✅ correct internal assignment
  //     } else {
  //       _errorMessage = response.message;
  //     }
  //   } catch (e, stackTrace) {
  //     _errorMessage = 'Something went wrong';
  //     debugPrint("🛑 Error in fetchProducts: $e");
  //     debugPrintStack(stackTrace: stackTrace);
  //   } finally {
  //     _isLoading = false;
  //     notifyListeners();
  //   }
  // }
}
