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
  final String? rzrpayOrderId;
  final String orderType;
  final String userId;
  final String amount;
  final String payMode;
  final int isPaymentDone;
  final String? cancelledAt;
  final String? cancelledBy;
  final String? reason;
  final String status;
  final String createdAt;
  final String updatedAt;
  final List<OrderItem> orderItems;

  Order({
    required this.id,
    required this.orderNo,
    this.rzrpayOrderId,
    required this.orderType,
    required this.userId,
    required this.amount,
    required this.payMode,
    required this.isPaymentDone,
    this.cancelledAt,
    this.cancelledBy,
    this.reason,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.orderItems,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] ?? '',
      orderNo: json['orderNo'] ?? '',
      rzrpayOrderId: json['rzrpayOrderId'],
      orderType: json['orderType'] ?? '',
      userId: json['userId'] ?? '',
      amount: json['amount'] ?? '0',
      payMode: json['payMode'] ?? '',
      isPaymentDone: json['isPaymentDone'] ?? 0,
      cancelledAt: json['cancelled_at'],
      cancelledBy: json['cancelledBy'],
      reason: json['reason'],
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
  final Product? product;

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
    this.product,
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
      product: json['product'] != null
          ? Product.fromJson(json['product'])
          : null,
    );
  }
}
class Product {
  final String id;
  final String categoryId;
  final String name;
  final int minimumStock;
  final String slug;
  final String salePrice;
  final String discount;
  final String gst;
  final String unit;
  final String description;
  final int freeService;
  final String? warrantyId;
  final String? thumbnail;
  final List<Feature> features;
  final List<Specification> specifications;
  final List<Faq> faqs;
  final List<String> productImages; // ✅ Added for product_image
  final String status;
  final String createdAt;
  final String updatedAt;

  Product({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.minimumStock,
    required this.slug,
    required this.salePrice,
    required this.discount,
    required this.gst,
    required this.unit,
    required this.description,
    required this.freeService,
    this.warrantyId,
    this.thumbnail,
    required this.features,
    required this.specifications,
    required this.faqs,
    required this.productImages,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? '',
      categoryId: json['categoryId'] ?? '',
      name: json['name'] ?? '',
      minimumStock: json['minimumStock'] ?? 0,
      slug: json['slug'] ?? '',
      salePrice: json['salePrice']?.toString() ?? '0',
      discount: json['discount']?.toString() ?? '0',
      gst: json['gst']?.toString() ?? '0',
      unit: json['unit'] ?? '',
      description: json['description'] ?? '',
      freeService: json['freeService'] ?? 0,
      warrantyId: json['warrantyId'],
      thumbnail: json['thumbnail'],
      features: (json['features'] as List? ?? [])
          .map((e) => Feature.fromJson(e))
          .toList(),
      specifications: (json['specifications'] as List? ?? [])
          .map((e) => Specification.fromJson(e))
          .toList(),
      faqs: (json['faqs'] as List? ?? [])
          .map((e) => Faq.fromJson(e))
          .toList(),
      productImages: (json['product_image'] as List? ?? [])
          .map((e) => e['image'].toString())
          .toList(),
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}

class Feature {
  final String id;
  final String feature;

  Feature({required this.id, required this.feature});

  factory Feature.fromJson(Map<String, dynamic> json) {
    return Feature(
      id: json['id'] ?? '',
      feature: json['feature'] ?? '',
    );
  }
}

class Specification {
  final String id;
  final String title;
  final String detail;

  Specification({
    required this.id,
    required this.title,
    required this.detail,
  });

  factory Specification.fromJson(Map<String, dynamic> json) {
    return Specification(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      detail: json['detail'] ?? '',
    );
  }
}

class Faq {
  final String id;
  final String question;
  final String answer;

  Faq({
    required this.id,
    required this.question,
    required this.answer,
  });

  factory Faq.fromJson(Map<String, dynamic> json) {
    return Faq(
      id: json['id'] ?? '',
      question: json['question'] ?? '',
      answer: json['answer'] ?? '',
    );
  }
}
