import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/request/cancel_order_request.dart';
import 'package:svr/models/request/cancel_service_request.dart';
import 'package:svr/models/response/cancel_order_response.dart';
import 'package:svr/models/response/cancel_service_response.dart';
import 'package:svr/services/api_service.dart';

class CancelOrderRepo {
  final _dio = ApiService.dio;

  Future<CancelOrderResponse> cancelOrder({
    required String orderId, // used in the URL
    required CancelOrderRequest request,
  }) async {
    final url = "${ApiConstants.cancelOrderUrl}/$orderId";

    final response = await _dio.post(
      url,
      data: request.toJson(),
    );

    return CancelOrderResponse.fromJson(response.data);
  }
}
