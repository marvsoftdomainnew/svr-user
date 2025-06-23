import 'package:dio/dio.dart';
import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/response/loginorsignup_response.dart';
import 'package:svr/services/api_service.dart';

class LoginOrSignupRepository {
  final _dio = ApiService.dio;
  Future<LoginorsignupResponse> login(String mobile) async {
    final response = await _dio.post(
      ApiConstants.loginUrl,
      data: {'mobile': mobile},
      options: Options(headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      }),
    );

    return LoginorsignupResponse.fromJson(response.data);
  }
}
