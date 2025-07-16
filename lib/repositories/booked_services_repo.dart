import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/response/booked_services_response.dart';
import 'package:svr/services/api_service.dart';

class BookedServicesRepo {
  final _dio = ApiService.dio;

  Future<BookedServicesResponse> fetchbookedServices() async {
    final response = await _dio.get(ApiConstants.bookedserviceUrl);

    return BookedServicesResponse.fromJson(response.data);
  }
}
