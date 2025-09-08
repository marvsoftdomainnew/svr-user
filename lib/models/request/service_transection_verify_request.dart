class ServiceTransectionVerifyRequest {
  final String rzpOrderId;
  final String rzpPaymentId;
  final String rzpSignature;
  final String amount;

  ServiceTransectionVerifyRequest({
    required this.rzpOrderId,
    required this.rzpPaymentId,
    required this.rzpSignature,
    required this.amount,
  });

  // Convert JSON to PaymentRequest
  factory ServiceTransectionVerifyRequest.fromJson(Map<String, dynamic> json) {
    return ServiceTransectionVerifyRequest(
      rzpOrderId: json['rzpOrderId'] ?? '',
      rzpPaymentId: json['rzpPaymentId'] ?? '',
      rzpSignature: json['rzpSignature'] ?? '',
      amount: json['amount'] ?? '',
    );
  }

  // Convert PaymentRequest to JSON
  Map<String, dynamic> toJson() {
    return {
      'rzpOrderId': rzpOrderId,
      'rzpPaymentId': rzpPaymentId,
      'rzpSignature': rzpSignature,
      'amount': amount,
    };
  }
}
