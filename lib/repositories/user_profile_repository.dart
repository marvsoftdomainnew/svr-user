import 'package:dio/dio.dart';
import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/response/profile_response.dart';
import 'package:svr/services/api_service.dart';

class ProfileRepo {
  final Dio _dio = ApiService.dio;

  Future<GetProfileResponse> getProfile() async {
    final response = await _dio.get(ApiConstants.profileUrl);
    return GetProfileResponse.fromJson(response.data);
  }
}
