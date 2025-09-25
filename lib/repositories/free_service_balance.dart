import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/response/free_service_balance_response.dart';
import 'package:svr/services/api_service.dart';

class FreeServiceBalanceRepo {
  final _dio = ApiService.dio;

  Future<FreeServiceBalanceResponse> fetchFreeServiceBalance() async {
    final url = ApiConstants.freeServiceBalanceUrl;

    final response = await _dio.get(url);
    return FreeServiceBalanceResponse.fromJson(response.data);
  }
}
