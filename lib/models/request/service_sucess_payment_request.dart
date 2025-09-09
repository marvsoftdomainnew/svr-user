class ServiceSucessPaymentRequest {
  final String rzpOrderId;
  final String rzpPaymentId;
  final String rzpSignature;
  final int amount;

  ServiceSucessPaymentRequest({
    required this.rzpOrderId,
    required this.rzpPaymentId,
    required this.rzpSignature,
    required this.amount,
  });

  // JSON me convert karne ke liye
  Map<String, dynamic> toJson() {
    return {
      "rzpOrderId": rzpOrderId,
      "rzpPaymentId": rzpPaymentId,
      "rzpSignature": rzpSignature,
      "amount": amount,
    };
  }

  // Agar response ya saved JSON se banana ho
  factory ServiceSucessPaymentRequest.fromJson(Map<String, dynamic> json) {
    return ServiceSucessPaymentRequest(
      rzpOrderId: json['rzpOrderId'] ?? '',
      rzpPaymentId: json['rzpPaymentId'] ?? '',
      rzpSignature: json['rzpSignature'] ?? '',
      amount: json['amount'] ?? 0,
    );
  }
}
