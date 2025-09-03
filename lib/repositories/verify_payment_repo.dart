import '../Constants/api_constants.dart';
import '../models/response/product_sucess_payment_response.dart';
import '../services/api_service.dart';

class RazorpayVerifyRepo {
  final _dio = ApiService.dio;

  Future<RazorpayVerifyResponse> verifyPayment({
    required String orderId,        
    required String rzpOrderId,
    required String rzpPaymentId,
    required String rzpSignature,
    required int amount,
  }) async {
    final url = "${ApiConstants.productverifyPaymentUrl}/$orderId";

    final body = {
      "rzpOrderId": rzpOrderId,
      "rzpPaymentId": rzpPaymentId,
      "rzpSignature": rzpSignature,
      "amount": amount,
    };

    // ✅ POST request
    final response = await _dio.post(url, data: body);

    return RazorpayVerifyResponse.fromJson(response.data);
  }
}
