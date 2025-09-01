class RazorpayVerifyRequest {
  final String rzpOrderId;
  final String rzpPaymentId;
  final String rzpSignature;
  final int amount;

  RazorpayVerifyRequest({
    required this.rzpOrderId,
    required this.rzpPaymentId,
    required this.rzpSignature,
    required this.amount,
  });

  Map<String, dynamic> toJson() {
    return {
      "rzpOrderId": rzpOrderId,
      "rzpPaymentId": rzpPaymentId,
      "rzpSignature": rzpSignature,
      "amount": amount,
    };
  }

  factory RazorpayVerifyRequest.fromJson(Map<String, dynamic> json) {
    return RazorpayVerifyRequest(
      rzpOrderId: json["rzpOrderId"] ?? "",
      rzpPaymentId: json["rzpPaymentId"] ?? "",
      rzpSignature: json["rzpSignature"] ?? "",
      amount: json["amount"] ?? 0,
    );
  }
}
