import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/response/services_response.dart';
import 'package:svr/services/api_service.dart';

class ServicesRepo {
  final _dio = ApiService.dio;

  Future<ServiceResponse> fetchServices() async {
    final response = await _dio.get(ApiConstants.servicesurl);

    return ServiceResponse.fromJson(response.data);
  }
}
