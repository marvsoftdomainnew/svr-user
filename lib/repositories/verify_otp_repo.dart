import 'package:dio/dio.dart';
import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/request/verify_otp_request.dart';
import 'package:svr/models/response/verify_otp_response.dart';
import 'package:svr/services/api_service.dart';

class VerifyOtpRepository {
  final _dio = ApiService.dio;

  Future<VerifyOtpResponse> verifyOtp(VerifyOtpRequest request) async {
    final response = await _dio.post(
      ApiConstants.VerifyOtpUrl,
      data: request.toJson(),
      options: Options(headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      }),
    );

    return VerifyOtpResponse.fromJson(response.data);
  }
}
