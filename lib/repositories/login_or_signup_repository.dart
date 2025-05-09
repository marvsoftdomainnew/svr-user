import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/request/loginorsignup_request_model.dart';
import 'package:svr/models/response/loginorsignup_response_model.dart';
import 'package:svr/services/api_service.dart';

class LoginOrSignupRepository {
  Future<LoginorsignupResponseModel> login(String mobile) async {
    final response = await ApiService.dio.post(
      ApiConstants.loginUrl,
      data: LoginorsignupRequestModel(mobile: mobile).toJson(),
    );
    if (response.statusCode == 200 && response.data['status'] == true) {
      return LoginorsignupResponseModel.fromJson(response.data['data']);
    } else {
      throw Exception(response.data['message'] ?? "Login failed");
    }
  }
}
