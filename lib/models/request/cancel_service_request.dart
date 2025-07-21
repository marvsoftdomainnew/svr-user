class CancelServiceRequest {
  final String description;

  CancelServiceRequest({required this.description});

  Map<String, dynamic> toJson() {
    return {
      'description': description,
    };
  }
}
