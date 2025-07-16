class BookedServicesResponse {
  final bool status;
  final int statusCode;
  final String message;
  final List<ServiceBooking> data;

  BookedServicesResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory BookedServicesResponse.fromJson(Map<String, dynamic> json) {
    return BookedServicesResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => ServiceBooking.fromJson(e))
              .toList() ??
          [],
    );
  }
}
class ServiceBooking {
  final String id;
  final String serviceId;
  final String userId;
  final String? employeeId;
  final String description;
  final String? verifiedAt;
  final String? completedAt;
  final String? cancelledAt;
  final String? cancelledBy;
  final String? reason;
  final String status;
  final String createdAt;
  final String updatedAt;
  final Service service;

  ServiceBooking({
    required this.id,
    required this.serviceId,
    required this.userId,
    this.employeeId,
    required this.description,
    this.verifiedAt,
    this.completedAt,
    this.cancelledAt,
    this.cancelledBy,
    this.reason,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.service,
  });

  factory ServiceBooking.fromJson(Map<String, dynamic> json) {
    return ServiceBooking(
      id: json['id'] ?? '',
      serviceId: json['serviceId'] ?? '',
      userId: json['userId'] ?? '',
      employeeId: json['employeeId'],
      description: json['description'] ?? '',
      verifiedAt: json['verified_at'],
      completedAt: json['completed_at'],
      cancelledAt: json['cancelled_at'],
      cancelledBy: json['cancelledBy'],
      reason: json['reason'],
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      service: Service.fromJson(json['service'] ?? {}),
    );
  }
}
class Service {
  final String id;
  final String name;
  final String rate;
  final String description;
  final String status;
  final String createdAt;
  final String updatedAt;

  Service({
    required this.id,
    required this.name,
    required this.rate,
    required this.description,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      rate: json['rate'] ?? '',
      description: json['description'] ?? '',
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}
