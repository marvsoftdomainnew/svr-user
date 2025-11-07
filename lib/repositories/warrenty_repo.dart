import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/response/warranty_response.dart';
import 'package:svr/services/api_service.dart';

class WarrentyRepo {
  final _dio = ApiService.dio;

  Future<WarrantyResponse> fetchWarrenty() async {
    final response = await _dio.get(ApiConstants.warrantyUrl);

    return WarrantyResponse.fromJson(response.data);
  }
}
