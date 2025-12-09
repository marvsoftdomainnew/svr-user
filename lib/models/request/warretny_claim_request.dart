class WarretnyClaimRequest {
  final String orderId;
  final String productId;
  final String purchaseDate;
  final String claimDate;
  final String issueDescription;

  WarretnyClaimRequest({
    required this.orderId,
    required this.productId,
    required this.purchaseDate,
    required this.claimDate,
    required this.issueDescription,
  });

  Map<String, dynamic> toJson() {
    return {
      "orderId": orderId,
      "productId": productId,
      "purchaseDate": purchaseDate,
      "claimDate": claimDate,
      "issueDescription": issueDescription,
    };
  }

  factory WarretnyClaimRequest.fromJson(Map<String, dynamic> json) {
    return WarretnyClaimRequest(
      orderId: json["orderId"],
      productId: json["productId"],
      purchaseDate: json["purchaseDate"],
      claimDate: json["claimDate"],
      issueDescription: json["issueDescription"],
    );
  }
}
