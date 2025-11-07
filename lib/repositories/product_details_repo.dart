import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/response/product_details_response.dart';
import 'package:svr/services/api_service.dart';

class ProductDetailsRepo {
  final _dio = ApiService.dio;

  Future<ProductDetailsResponse> getProductDetails({
    required String productId,
  }) async {
    final url = "${ApiConstants.productDetailsurl}/$productId";

    final response = await _dio.get(url);

    return ProductDetailsResponse.fromJson(response.data);
  }
}
