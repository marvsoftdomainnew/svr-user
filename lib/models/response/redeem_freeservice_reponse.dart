class RedeemFreeserviceReponse {
  final bool status;
  final int statusCode;
  final String message;

  RedeemFreeserviceReponse({
    required this.status,
    required this.statusCode,
    required this.message,
  });

  factory RedeemFreeserviceReponse.fromJson(Map<String, dynamic> json) {
    return RedeemFreeserviceReponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'status': status, 'statusCode': statusCode, 'message': message};
  }
}
