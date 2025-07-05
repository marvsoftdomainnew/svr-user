class BookServiceRequest {
  final String description;

  BookServiceRequest({required this.description});

  Map<String, dynamic> toJson() {
    return {
      'description': description,
    };
  }
}
