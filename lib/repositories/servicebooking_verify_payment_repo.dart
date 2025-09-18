import 'package:svr/models/response/service_sucess_payment_response.dart';

import '../Constants/api_constants.dart';
import '../services/api_service.dart';

class ServicebookingVerifyPaymentRepo {
  final _dio = ApiService.dio;

  Future<ServiceSucessPaymentResponse> createserviceTransaction({
    required String bookingId,
    required String rzpOrderId,
    required String rzpPaymentId,
    required String rzpSignature,
    // required String txnNo,
    required int amount,
  }) async {
    final url = "${ApiConstants.verifyServicePaymentUrl}/$bookingId";

    final body = {
      "bookingId": bookingId,
      "rzpOrderId": rzpOrderId,
      "rzpPaymentId": rzpPaymentId,
      "rzpSignature": rzpSignature,
      // "txnNo": txnNo,
      "amount": amount,
    };

    // ✅ POST request
    final response = await _dio.post(url, data: body);

    return ServiceSucessPaymentResponse.fromJson(response.data);
  }
}
