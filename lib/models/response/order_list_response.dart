class OrderListResponse {
  final bool status;
  final int statusCode;
  final String message;
  final List<Order> data;

  OrderListResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory OrderListResponse.fromJson(Map<String, dynamic> json) {
    return OrderListResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => Order.fromJson(e))
          .toList(),
    );
  }
}

class Order {
  final String id;
  final String orderNo;
  final String userId;
  final String amount;
  final String payMode;
  final int isPaymentDone;
  final String cancelledBy;
  final String reason;
  final String status;
  final String createdAt;
  final String updatedAt;
  final List<OrderItem> orderItems;

  Order({
    required this.id,
    required this.orderNo,
    required this.userId,
    required this.amount,
    required this.payMode,
    required this.isPaymentDone,
    required this.cancelledBy,
    required this.reason,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.orderItems,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] ?? '',
      orderNo: json['orderNo'] ?? '',
      userId: json['userId'] ?? '',
      amount: json['amount'] ?? '',
      payMode: json['payMode'] ?? '',
      isPaymentDone: json['isPaymentDone'] ?? 0,
      cancelledBy: json['cancelledBy'] ?? '',
      reason: json['reason'] ?? '',
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      orderItems: (json['order_items'] as List<dynamic>? ?? [])
          .map((e) => OrderItem.fromJson(e))
          .toList(),
    );
  }
}

class OrderItem {
  final String id;
  final String orderId;
  final String productId;
  final int quantity;
  final String price;
  final String discount;
  final String discountAmount;
  final String gst;
  final String gstAmount;
  final String grossAmount;
  final String status;
  final String createdAt;
  final String updatedAt;

  OrderItem({
    required this.id,
    required this.orderId,
    required this.productId,
    required this.quantity,
    required this.price,
    required this.discount,
    required this.discountAmount,
    required this.gst,
    required this.gstAmount,
    required this.grossAmount,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'] ?? '',
      orderId: json['orderId'] ?? '',
      productId: json['productId'] ?? '',
      quantity: json['quantity'] ?? 0,
      price: json['price'] ?? '0',
      discount: json['discount'] ?? '0',
      discountAmount: json['discountAmount'] ?? '0',
      gst: json['gst'] ?? '0',
      gstAmount: json['gstAmount'] ?? '0',
      grossAmount: json['grossAmount'] ?? '0',
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}














// class OrderListResponse {
//   final bool status;
//   final int statusCode;
//   final String message;
//   final List<Order> data;

//   OrderListResponse({
//     required this.status,
//     required this.statusCode,
//     required this.message,
//     required this.data,
//   });

//   factory OrderListResponse.fromJson(Map<String, dynamic> json) {
//     return OrderListResponse(
//       status: json['status'],
//       statusCode: json['statusCode'],
//       message: json['message'],
//       data: (json['data'] as List).map((item) => Order.fromJson(item)).toList(),
//     );
//   }
// }

// class Order {
//   final String id;
//   final String orderNo;
//   final String userId;
//   final String amount;
//   final String? payMode;
//   final int isPaymentDone;
//   final String status;
//   final String createdAt;
//   final String updatedAt;
//   final List<OrderItem> orderItems;

//   Order({
//     required this.id,
//     required this.orderNo,
//     required this.userId,
//     required this.amount,
//     this.payMode,
//     required this.isPaymentDone,
//     required this.status,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.orderItems,
//   });

//   factory Order.fromJson(Map<String, dynamic> json) {
//     return Order(
//       id: json['id'],
//       orderNo: json['orderNo'],
//       userId: json['userId'],
//       amount: json['amount'],
//       payMode: json['payMode']??'Cash',
//       isPaymentDone: json['isPaymentDone'],
//       status: json['status'],
//       createdAt: json['created_at'],
//       updatedAt: json['updated_at'],
//       orderItems:
//           (json['order_items'] as List)
//               .map((item) => OrderItem.fromJson(item))
//               .toList(),
//     );
//   }
// }

// class OrderItem {
//   final String id;
//   final String orderId;
//   final String productId;
//   final int quantity;
//   final String price;
//   final String discount;
//   final String discountAmount;
//   final String gst;
//   final String gstAmount;
//   final String grossAmount;
//   final String status;
//   final String createdAt;
//   final String updatedAt;

//   OrderItem({
//     required this.id,
//     required this.orderId,
//     required this.productId,
//     required this.quantity,
//     required this.price,
//     required this.discount,
//     required this.discountAmount,
//     required this.gst,
//     required this.gstAmount,
//     required this.grossAmount,
//     required this.status,
//     required this.createdAt,
//     required this.updatedAt,
//   });

//   factory OrderItem.fromJson(Map<String, dynamic> json) {
//     return OrderItem(
//       id: json['id'],
//       orderId: json['orderId'],
//       productId: json['productId'],
//       quantity: json['quantity'],
//       price: json['price'],
//       discount: json['discount'],
//       discountAmount: json['discountAmount'],
//       gst: json['gst'],
//       gstAmount: json['gstAmount'],
//       grossAmount: json['grossAmount'],
//       status: json['status'],
//       createdAt: json['created_at'],
//       updatedAt: json['updated_at'],
//     );
//   }
// }
