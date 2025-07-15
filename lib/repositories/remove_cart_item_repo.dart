import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/response/remove_cart_item_response.dart';
import 'package:svr/services/api_service.dart';

class RemoveCartItemRepo {
  final _dio = ApiService.dio;

  Future<DeleteCartResponse> removeFromCart({
    required String productId,
  }) async {
    final url = "${ApiConstants.removeFromCartUrl}/$productId";

    final response = await _dio.post(url);
    return DeleteCartResponse.fromJson(response.data);
  }
}
