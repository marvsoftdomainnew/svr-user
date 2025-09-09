import '../Constants/api_constants.dart';
import '../models/request/service_transection_verify_request.dart';
import '../models/response/service_transection_verify_response.dart';
import '../services/api_service.dart';

class ServicePaymentVerifyRepo {
  final _dio = ApiService.dio;

  Future<ServiceTransectionVerifyResponse> verifyServicePayment({
    required String bookingId,
    required ServiceTransectionVerifyRequest serviceTransectionVerifyRequest,
  }) async {
    // ✅ API URL with bookingId
    final url = "${ApiConstants.verifyservicetransectionUrl}/$bookingId";

    // ✅ POST request with body from PaymentRequest
    final response = await _dio.post(
      url,
      data: serviceTransectionVerifyRequest.toJson(),
    );

    // ✅ Parse response
    return ServiceTransectionVerifyResponse.fromJson(response.data);
  }
}
