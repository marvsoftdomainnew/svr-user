import 'package:svr/Constants/api_constants.dart';
import 'package:svr/services/api_service.dart';

import '../models/response/redeem_freeservice_reponse.dart';

class RedeemFreeServiceRepo {
  final _dio = ApiService.dio;

  Future<RedeemFreeserviceReponse> redeemService({
    required String id,
  }) async {
    final url = "${ApiConstants.redeemFreeServiceUrl}/$id";

    final response = await _dio.get(url);

    return RedeemFreeserviceReponse.fromJson(response.data);
  }
}
