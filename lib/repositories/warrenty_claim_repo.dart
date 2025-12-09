import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/request/warretny_claim_request.dart';
import 'package:svr/models/response/warrenty_claim_response.dart';
import 'package:svr/services/api_service.dart';

class WarrentyClaimRepo {
  final _dio = ApiService.dio;

 Future<WarrentyClaimResponse> calimWarrenty({
  required String warrantyId,
  required WarretnyClaimRequest request,
}) async {
  final url = "${ApiConstants.warretnyClaimUrl}/$warrantyId";

  final response = await _dio.post(
    url,
    data: request.toJson(),  // 👈  body yahan jaayegi
  );

  return WarrentyClaimResponse.fromJson(response.data);
}

}
