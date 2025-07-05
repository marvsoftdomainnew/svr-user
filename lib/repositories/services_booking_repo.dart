import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/request/services_booking_request.dart';
import 'package:svr/models/response/services_booking_response.dart';
import 'package:svr/services/api_service.dart';

class ServicesBookingRepo {
  final _dio = ApiService.dio;

  Future<BookServiceResponse> bookservice({
    required String serviceId,
    required BookServiceRequest request,
  }) async {
    final url = "${ApiConstants.bookserviceurl}/$serviceId";

    final response = await _dio.post(url, data: request.toJson());

    return BookServiceResponse.fromJson(response.data);
  }
}

// class ServicesBookingRepo {
//   final _dio = ApiService.dio;

//   Future<BookServiceResponse> bookservice(
//   BookServiceRequest request,
//   ) async {
//     final response = await _dio.post(
//       ApiConstants.bookserviceurl.$rep,
//       data: request.toJson(),
//     );

//     return BookServiceResponse.fromJson(response.data);
//   }
// }
