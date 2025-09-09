class ServiceSucessPaymentResponse {
  final bool status;
  final int statusCode;
  final String message;
  final TransactionData data;

  ServiceSucessPaymentResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory ServiceSucessPaymentResponse.fromJson(Map<String, dynamic> json) {
    return ServiceSucessPaymentResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: TransactionData.fromJson(json['data']),
    );
  }
}

class TransactionData {
  final String userId;
  final String bookingId;
  final String rzpOrderId;
  final String rzpPaymentId;
  final String rzpSignature;
  final String txnNo;
  final int amount;
  final String id;
  final String createdAt;
  final String updatedAt;

  TransactionData({
    required this.userId,
    required this.bookingId,
    required this.rzpOrderId,
    required this.rzpPaymentId,
    required this.rzpSignature,
    required this.txnNo,
    required this.amount,
    required this.id,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TransactionData.fromJson(Map<String, dynamic> json) {
    return TransactionData(
      userId: json['userId'] ?? '',
      bookingId: json['bookingId'] ?? '',
      rzpOrderId: json['rzpOrderId'] ?? '',
      rzpPaymentId: json['rzpPaymentId'] ?? '',
      rzpSignature: json['rzpSignature'] ?? '',
      txnNo: json['txnNo'] ?? '',
      amount: json['amount'] ?? 0,
      id: json['id'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}
