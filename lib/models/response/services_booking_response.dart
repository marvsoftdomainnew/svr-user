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
      status: json['status'],
      statusCode: json['statusCode'],
      message: json['message'],
      data: BookedServiceData.fromJson(json['data']),
    );
  }
}

class BookedServiceData {
  final String id;
  final String serviceId;
  final String userId;
  final String description;
  final String createdAt;
  final String updatedAt;

  BookedServiceData({
    required this.id,
    required this.serviceId,
    required this.userId,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BookedServiceData.fromJson(Map<String, dynamic> json) {
    return BookedServiceData(
      id: json['id'],
      serviceId: json['serviceId'],
      userId: json['userId'],
      description: json['description'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
