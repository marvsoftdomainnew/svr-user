import 'package:svr/constants/api_constants.dart';
import 'package:svr/models/response/place_order_response.dart';
import 'package:svr/services/api_service.dart';

class OrderPlaceRepo {
  final _dio = ApiService.dio;

  Future<OrderResponse> placeOrder({
    required Map<String, dynamic> request,
  }) async {
    try {
      final url = ApiConstants.placeOrderUrl;
      final response = await _dio.post(url, data: request);

      return OrderResponse.fromJson(response.data);
    } catch (e) {
      // ✅ Error handling
      throw Exception("Failed to place order: $e");
    }
  }
}
