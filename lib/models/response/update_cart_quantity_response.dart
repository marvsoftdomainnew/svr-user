class UpdateCartQuantityResponse {
  final bool status;
  final int statusCode;
  final String message;

  UpdateCartQuantityResponse({
    required this.status,
    required this.statusCode,
    required this.message,
  });

  factory UpdateCartQuantityResponse.fromJson(Map<String, dynamic> json) {
    return UpdateCartQuantityResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
    );
  }
}
