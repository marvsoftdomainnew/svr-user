import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/response/cart_item_list_response.dart';
import 'package:svr/services/api_service.dart';

class CartItemRepo {
  final _dio = ApiService.dio;

  Future<CartItemListResponse> fetchcartItems() async {
    final response = await _dio.get(ApiConstants.cartitemurl);

    return CartItemListResponse.fromJson(response.data);
  }
}
