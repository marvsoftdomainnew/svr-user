class ServiceBookingResponse {
  final bool status;
  final int statusCode;
  final String message;
  final ServiceData? data;

  ServiceBookingResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory ServiceBookingResponse.fromJson(Map<String, dynamic> json) {
    return ServiceBookingResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: json['data'] != null ? ServiceData.fromJson(json['data']) : null,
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

class ServiceData {
  final ServiceDetails? service;

  ServiceData({this.service});

  factory ServiceData.fromJson(Map<String, dynamic> json) {
    return ServiceData(
      service: json['service'] != null
          ? ServiceDetails.fromJson(json['service'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'service': service?.toJson(),
    };
  }
}

class ServiceDetails {
  final String serviceId;
  final String userId;
  final String rzrpayOrderId;
  final String amount;
  final String description;
  final String id;
  final String updatedAt;
  final String createdAt;

  ServiceDetails({
    required this.serviceId,
    required this.userId,
    required this.rzrpayOrderId,
    required this.amount,
    required this.description,
    required this.id,
    required this.updatedAt,
    required this.createdAt,
  });

  factory ServiceDetails.fromJson(Map<String, dynamic> json) {
    return ServiceDetails(
      serviceId: json['serviceId'] ?? '',
      userId: json['userId'] ?? '',
      rzrpayOrderId: json['rzrpayOrderId'] ?? '',
      amount: json['amount'] ?? '',
      description: json['description'] ?? '',
      id: json['id'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'serviceId': serviceId,
      'userId': userId,
      'rzrpayOrderId': rzrpayOrderId,
      'amount': amount,
      'description': description,
      'id': id,
      'updated_at': updatedAt,
      'created_at': createdAt,
    };
  }
}
