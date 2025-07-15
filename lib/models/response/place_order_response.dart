class OrderPlacedResponse {
  final bool status;
  final int statusCode;
  final String message;
  final OrderData? data;

  OrderPlacedResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory OrderPlacedResponse.fromJson(Map<String, dynamic> json) {
    return OrderPlacedResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: json['data'] != null ? OrderData.fromJson(json['data']) : null,
    );
  }
}

class OrderData {
  final String userId;
  final String orderNo;
  final double amount;
  final String id;
  final String updatedAt;
  final String createdAt;

  OrderData({
    required this.userId,
    required this.orderNo,
    required this.amount,
    required this.id,
    required this.updatedAt,
    required this.createdAt,
  });

  factory OrderData.fromJson(Map<String, dynamic> json) {
    return OrderData(
      userId: json['userId'] ?? '',
      orderNo: json['orderNo'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      id: json['id'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }
}
