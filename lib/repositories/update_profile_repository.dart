import 'package:dio/dio.dart';
import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/request/update_profile_request.dart';
import 'package:svr/models/response/update_profile_response.dart';
import 'package:svr/services/api_service.dart';

class UpdateProfileRepository {
  final _dio = ApiService.dio;

  Future<UpdateProfileResponse> updateProfile(
    UpdateProfileRequest request,
  ) async {
    final response = await _dio.post(
      ApiConstants.updateprofileUrl,
      data: request.toJson(),
    );

    return UpdateProfileResponse.fromJson(response.data);
  }
}
