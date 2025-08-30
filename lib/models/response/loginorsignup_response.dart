class LoginorsignupResponse {
  final bool status;
  final int statusCode;
  final String message;
  final OtpData? data;

  LoginorsignupResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory LoginorsignupResponse.fromJson(Map<String, dynamic> json) {
    return LoginorsignupResponse(
      status: json['status'] == true,
      statusCode: int.tryParse(json['statusCode'].toString()) ?? 0,
      message: json['message']?.toString() ?? '',
      data: json['data'] != null ? OtpData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'statusCode': statusCode,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class OtpData {
  final int otp;

  OtpData({required this.otp});

  factory OtpData.fromJson(Map<String, dynamic> json) {
    return OtpData(
      otp: int.tryParse(json['otp'].toString()) ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'otp': otp,
    };
  }
}
