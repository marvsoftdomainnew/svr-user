import 'package:dio/dio.dart';
import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/response/product_response.dart';
import 'package:svr/services/api_service.dart';

class ProductRepo {
  final _dio = ApiService.dio;

  Future<ProductResponse> fetchProducts() async {
    final response = await _dio.get(ApiConstants.products);

    return ProductResponse.fromJson(response.data);
  }
}
