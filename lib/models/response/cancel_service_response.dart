class CancelServiceResponse {
  final bool status;
  final int statusCode;
  final String message;

  CancelServiceResponse({
    required this.status,
    required this.statusCode,
    required this.message,
  });

  factory CancelServiceResponse.fromJson(Map<String, dynamic> json) {
    return CancelServiceResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'statusCode': statusCode,
      'message': message,
    };
  }
}
