class ServiceResponse {
  final bool status;
  final int statusCode;
  final String message;
  final List<Service> data;

  ServiceResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory ServiceResponse.fromJson(Map<String, dynamic> json) {
    return ServiceResponse(
      status: json['status'],
      statusCode: json['statusCode'],
      message: json['message'],
      data: (json['data'] as List<dynamic>)
          .map((e) => Service.fromJson(e))
          .toList(),
    );
  }
}

class Service {
  final String id;
  final String name;
  final String rate;
  final String? description;

  Service({
    required this.id,
    required this.name,
    required this.rate,
     this.description,
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'],
      name: json['name'],
      rate: json['rate'],
      description: json['description'],
    );
  }
}
