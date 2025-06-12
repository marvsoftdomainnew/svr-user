import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/request/loginorsignup_request.dart';
import 'package:svr/models/response/loginorsignup_response.dart';
import 'package:svr/services/api_service.dart';

class LoginOrSignupRepository {
  Future<LoginorsignupResponse> login(String mobile) async {
    final response = await ApiService.dio.post(
      ApiConstants.loginUrl,
      data: LoginorsignupRequest(mobile: mobile).toJson(),
    );
    return LoginorsignupResponse.fromJson(response.data['data']);
  }
}
