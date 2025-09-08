import 'package:svr/Constants/api_constants.dart';

import 'package:svr/services/api_service.dart';

import '../models/request/services_booking_request.dart';
import '../models/response/services_booking_response.dart';

class ServiceBookingRepo {
  final _dio = ApiService.dio;

  Future<ServiceBookingResponse> bookService({
    required String serviceId,
    required ServicesBookingRequest request,
  }) async {
    final url = "${ApiConstants.bookserviceurl}/$serviceId";

    final response = await _dio.post(url, data: request.toJson());

    return ServiceBookingResponse.fromJson(response.data);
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
