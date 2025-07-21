import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/response/update_cart_quantity_response.dart';
import 'package:svr/services/api_service.dart';

class UpdateCartQuantityRepo {
  final _dio = ApiService.dio;

  Future<UpdateCartQuantityResponse> updateCartQuantity({
    required String itemId, 
    required int quantity,
  }) async {
    final url = "${ApiConstants.updateCartQuantityUrl}/$itemId";

    final response = await _dio.post(
      url,
      data: {
        'quantity': quantity,
      },
    );

    return UpdateCartQuantityResponse.fromJson(response.data);
  }
}
