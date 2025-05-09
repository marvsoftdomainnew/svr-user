import 'package:dio/dio.dart';

class NetworkExceptions {
  static String getErrorMessage(DioError error) {
    switch (error.type) {
      case DioErrorType.connectionTimeout:
        return "Connection Timeout";
      case DioErrorType.sendTimeout:
        return "Send Timeout";
      case DioErrorType.receiveTimeout:
        return "Receive Timeout";
      case DioErrorType.badResponse:
        return "Received invalid status: ${error.response?.statusCode}";
      case DioErrorType.cancel:
        return "Request Cancelled";
      default:
        return "Unexpected error occurred";
    }
  }
}
