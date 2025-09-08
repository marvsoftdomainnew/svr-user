class ServicesBookingRequest {
  final String payMode;
  final String description;

  ServicesBookingRequest({
    required this.payMode,
    required this.description,
  });

  Map<String, dynamic> toJson() {
    return {
      'payMode': payMode,
      'description': description,
    };
  }
}
