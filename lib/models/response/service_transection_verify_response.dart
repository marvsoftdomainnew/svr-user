class ServiceTransectionVerifyResponse {
  final bool status;
  final int statusCode;
  final String message;
  final ServiceTransectionverifyData? data;

  ServiceTransectionVerifyResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory ServiceTransectionVerifyResponse.fromJson(Map<String, dynamic> json) {
    return ServiceTransectionVerifyResponse(
      status: json['status'] is bool
          ? json['status']
          : json['status'].toString().toLowerCase() == 'true',
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? ServiceTransectionverifyData.fromJson(json['data'])
          : null,
    );
  }


  // factory ServiceTransectionVerifyResponse.fromJson(Map<String, dynamic> json) {
  //   return ServiceTransectionVerifyResponse(
  //     status: json['status'] ?? false,
  //     statusCode: json['statusCode'] ?? 0,
  //     message: json['message'] ?? '',
  //     data: json['data'] != null
  //         ? ServiceTransectionverifyData.fromJson(json['data'])
  //         : null,
  //   );
  // }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'statusCode': statusCode,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class ServiceTransectionverifyData {
  final String userId;
  final String bookingId;
  final String rzpOrderId;
  final String rzpPaymentId;
  final String rzpSignature;
  final String txnNo;
  final int amount;
  final String id;
  final String updatedAt;
  final String createdAt;

  ServiceTransectionverifyData({
    required this.userId,
    required this.bookingId,
    required this.rzpOrderId,
    required this.rzpPaymentId,
    required this.rzpSignature,
    required this.txnNo,
    required this.amount,
    required this.id,
    required this.updatedAt,
    required this.createdAt,
  });

  factory ServiceTransectionverifyData.fromJson(Map<String, dynamic> json) {
    return ServiceTransectionverifyData(
      userId: json['userId'] ?? '',
      bookingId: json['bookingId'] ?? '',
      rzpOrderId: json['rzpOrderId'] ?? '',
      rzpPaymentId: json['rzpPaymentId'] ?? '',
      rzpSignature: json['rzpSignature'] ?? '',
      txnNo: json['txnNo'] ?? '',
      amount: (double.tryParse(json['amount'].toString())?.toInt()) ?? 0,

      // amount: json['amount'] ?? 0,
      id: json['id'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'bookingId': bookingId,
      'rzpOrderId': rzpOrderId,
      'rzpPaymentId': rzpPaymentId,
      'rzpSignature': rzpSignature,
      'txnNo': txnNo,
      'amount': amount,
      'id': id,
      'updated_at': updatedAt,
      'created_at': createdAt,
    };
  }
}
