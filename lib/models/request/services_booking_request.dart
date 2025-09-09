class BookServiceRequest {
  final String payMode;
  final String description;

  BookServiceRequest({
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
