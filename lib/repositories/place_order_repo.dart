import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/response/place_order_response.dart';
import 'package:svr/services/api_service.dart';

class OrderPlaceRepo {
  final _dio = ApiService.dio;

  Future<OrderPlacedResponse> placeOrder({
    required Map<String, dynamic> request,
  }) async {
    final url = ApiConstants.placeOrderUrl;

    final response = await _dio.post(url, data: request);

    return OrderPlacedResponse.fromJson(response.data);
  }
}
