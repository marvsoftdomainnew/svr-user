class WarrentyClaimResponse {
  final bool status;
  final int statusCode;
  final String message;
  final WarrentyClaimData? data;

  WarrentyClaimResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory WarrentyClaimResponse.fromJson(Map<String, dynamic> json) {
    return WarrentyClaimResponse(
      status: json['status'],
      statusCode: json['statusCode'],
      message: json['message'],
      data: json['data'] != null ? WarrentyClaimData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "status": status,
      "statusCode": statusCode,
      "message": message,
      "data": data?.toJson(),
    };
  }
}
class WarrentyClaimData {
  final String orderId;
  final String productId;
  final String userId;
  final String warrantyId;
  final String purchaseDate;
  final String claimDate;
  final String issueDescription;
  final String id;
  final String updatedAt;
  final String createdAt;

  WarrentyClaimData({
    required this.orderId,
    required this.productId,
    required this.userId,
    required this.warrantyId,
    required this.purchaseDate,
    required this.claimDate,
    required this.issueDescription,
    required this.id,
    required this.updatedAt,
    required this.createdAt,
  });

  factory WarrentyClaimData.fromJson(Map<String, dynamic> json) {
    return WarrentyClaimData(
      orderId: json['orderId'],
      productId: json['productId'],
      userId: json['userId'],
      warrantyId: json['warrantyId'],
      purchaseDate: json['purchaseDate'],
      claimDate: json['claimDate'],
      issueDescription: json['issueDescription'],
      id: json['id'],
      updatedAt: json['updated_at'],
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "orderId": orderId,
      "productId": productId,
      "userId": userId,
      "warrantyId": warrantyId,
      "purchaseDate": purchaseDate,
      "claimDate": claimDate,
      "issueDescription": issueDescription,
      "id": id,
      "updated_at": updatedAt,
      "created_at": createdAt,
    };
  }
}
