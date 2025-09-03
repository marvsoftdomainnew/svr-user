class OrderResponse {
  final bool status;
  final int statusCode;
  final String message;
  final OrderData? data;

  OrderResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory OrderResponse.fromJson(Map<String, dynamic> json) {
    return OrderResponse(
      status: json["status"] ?? false,
      statusCode: json["statusCode"] ?? 0,
      message: json["message"] ?? "",
      data: json["data"] != null ? OrderData.fromJson(json["data"]) : null,
    );
  }
}

class OrderData {
  final Order order;
  final String? razorpayKey; // Online case me aata hai, COD case me null hoga

  OrderData({
    required this.order,
    this.razorpayKey,
  });

  factory OrderData.fromJson(Map<String, dynamic> json) {
    return OrderData(
      order: Order.fromJson(json["order"]),
      razorpayKey: json["razorpay_key"], // COD case me ye null rahega
    );
  }
}

class Order {
  final String userId;
  final String rzrpayOrderId;
  final String orderNo;
  final double amount;
  final String paymode;
  final String id;
  final String updatedAt;
  final String createdAt;

  Order({
    required this.userId,
    required this.rzrpayOrderId,
    required this.orderNo,
    required this.amount,
    required this.paymode,
    required this.id,
    required this.updatedAt,
    required this.createdAt,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      userId: json["userId"] ?? "",
      rzrpayOrderId: json["rzrpayOrderId"]??"",
      orderNo: json["orderNo"] ?? "",
      amount: (json["amount"] as num).toDouble(),
      paymode: json["paymode"] ?? "",
      id: json["id"] ?? "",
      updatedAt: json["updated_at"] ?? "",
      createdAt: json["created_at"] ?? "",
    );
  }
}
