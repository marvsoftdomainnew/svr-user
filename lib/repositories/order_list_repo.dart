import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/response/order_list_response.dart';
import 'package:svr/services/api_service.dart';

class OrderListRepo {
  final _dio = ApiService.dio;

  Future<OrderListResponse> fetchOrders() async {
    final response = await _dio.get(ApiConstants.orderurl);

    return OrderListResponse.fromJson(response.data);
  }
}
