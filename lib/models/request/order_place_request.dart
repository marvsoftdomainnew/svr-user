class OrderRequest {
  final String paymentMode;

  OrderRequest({required this.paymentMode});

  Map<String, dynamic> toJson() {
    return {
      "paymentMode": paymentMode,
    };
  }
}
