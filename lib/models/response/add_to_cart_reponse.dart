class AddToCartResponse {
  final bool status;
  final int statusCode;
  final String message;

  AddToCartResponse({
    required this.status,
    required this.statusCode,
    required this.message,
  });

  factory AddToCartResponse.fromJson(Map<String, dynamic> json) {
    return AddToCartResponse(
      status: json['status'],
      statusCode: json['statusCode'],
      message: json['message'],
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
