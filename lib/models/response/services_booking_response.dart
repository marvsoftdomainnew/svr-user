class BookServiceResponse {
  final bool status;
  final int statusCode;
  final String message;
  final BookedServiceData data;

  BookServiceResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory BookServiceResponse.fromJson(Map<String, dynamic> json) {
    return BookServiceResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: BookedServiceData.fromJson(json['data']['service']),
    );
  }
}

class BookedServiceData {
  final String id;
  final String serviceId;
  final String userId;
  final String rzrpayOrderId;
  final String amount;
  final String description;
  final String createdAt;
  final String updatedAt;

  BookedServiceData({
    required this.id,
    required this.serviceId,
    required this.userId,
    required this.rzrpayOrderId,
    required this.amount,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BookedServiceData.fromJson(Map<String, dynamic> json) {
    return BookedServiceData(
      id: json['id'] ?? '',
      serviceId: json['serviceId'] ?? '',
      userId: json['userId'] ?? '',
      rzrpayOrderId: json['rzrpayOrderId'] ?? '',
      amount: json['amount'] ?? '0.0',
      description: json['description'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}
