class CancelServiceRequest {
  final String reason;

  CancelServiceRequest({required this.reason});

  Map<String, dynamic> toJson() {
    return {
      'reason': reason,
    };
  }
}
