class DeleteCartResponse {
  final bool status;
  final int statusCode;
  final String message;

  DeleteCartResponse({
    required this.status,
    required this.statusCode,
    required this.message,
  });

  factory DeleteCartResponse.fromJson(Map<String, dynamic> json) {
    return DeleteCartResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
    );
  }
}