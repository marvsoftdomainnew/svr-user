import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/response/add_to_cart_reponse.dart';
import 'package:svr/services/api_service.dart';

class AddToCartRepo {
  final _dio = ApiService.dio;

  Future<AddToCartResponse> addtocart({required String productId}) async {
    final url = "${ApiConstants.addtocarturl}/$productId";

    final response = await _dio.post(url);
    return AddToCartResponse.fromJson(response.data);
  }
}


// class AddToCartRepo {
//   final _dio = ApiService.dio;

//   Future<AddToCartResponse> addtocart({
//     required String serviceId,
//     required BookServiceRequest request,
//   }) async {
//     final url = "${ApiConstants.addtocarturl}/$serviceId";

//     final response = await _dio.post(url, data: request.toJson());

//     return AddToCartResponse.fromJson(response.data);
//   }
// }

