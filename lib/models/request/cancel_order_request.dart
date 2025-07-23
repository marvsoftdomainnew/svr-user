class CancelOrderRequest {
  final String reason;

  CancelOrderRequest({required this.reason});

  Map<String, dynamic> toJson() {
    return {
      'reason': reason,
    };
  }
}
