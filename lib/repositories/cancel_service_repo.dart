import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/request/cancel_service_request.dart';
import 'package:svr/models/response/cancel_service_response.dart';
import 'package:svr/services/api_service.dart';

class CancelServiceRepo {
  final _dio = ApiService.dio;

  Future<CancelServiceResponse> cancelService({
    required String bookingId, // used in the URL
    required CancelServiceRequest request,
  }) async {
    final url = "${ApiConstants.cancelServiceUrl}/$bookingId";

    final response = await _dio.post(
      url,
      data: request.toJson(),
    );

    return CancelServiceResponse.fromJson(response.data);
  }
}
