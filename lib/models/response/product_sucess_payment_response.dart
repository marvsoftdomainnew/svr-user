class RazorpayVerifyResponse {
  final bool status;
  final int statusCode;
  final String message;
  final RazorpayTransactionData? data;

  RazorpayVerifyResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory RazorpayVerifyResponse.fromJson(Map<String, dynamic> json) {
    return RazorpayVerifyResponse(
      status: json["status"] ?? false,
      statusCode: json["statusCode"] ?? 0,
      message: json["message"] ?? "",
      data: json["data"] != null
          ? RazorpayTransactionData.fromJson(json["data"])
          : null,
    );
  }
}

class RazorpayTransactionData {
  final String userId;
  final String orderId;
  final String rzpOrderId;
  final String rzpPaymentId;
  final String rzpSignature;
  final String txnNo;
  final int amount;
  final String id;
  final String updatedAt;
  final String createdAt;

  RazorpayTransactionData({
    required this.userId,
    required this.orderId,
    required this.rzpOrderId,
    required this.rzpPaymentId,
    required this.rzpSignature,
    required this.txnNo,
    required this.amount,
    required this.id,
    required this.updatedAt,
    required this.createdAt,
  });

  factory RazorpayTransactionData.fromJson(Map<String, dynamic> json) {
    return RazorpayTransactionData(
      userId: json["userId"] ?? "",
      orderId: json["orderId"] ?? "",
      rzpOrderId: json["rzpOrderId"] ?? "",
      rzpPaymentId: json["rzpPaymentId"] ?? "",
      rzpSignature: json["rzpSignature"] ?? "",
      txnNo: json["txnNo"] ?? "",
      amount: json["amount"] ?? 0,
      id: json["id"] ?? "",
      updatedAt: json["updated_at"] ?? "",
      createdAt: json["created_at"] ?? "",
    );
  }
}
