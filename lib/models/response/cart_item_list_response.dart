class CartItemListResponse {
  final bool status;
  final int statusCode;
  final String message;
  final List<CartItem> data;

  CartItemListResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory CartItemListResponse.fromJson(Map<String, dynamic> json) {
    return CartItemListResponse(
      status: json['status'],
      statusCode: json['statusCode'],
      message: json['message'],
      data:
          (json['data'] as List)
              .map((item) => CartItem.fromJson(item))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'statusCode': statusCode,
      'message': message,
      'data': data.map((e) => e.toJson()).toList(),
    };
  }
}

class CartItem {
  final String id;
  final String userId;
  final String productId;
  int quantity;
  final String status;
  final String createdAt;
  final String updatedAt;
  final Product product;

  CartItem({
    required this.id,
    required this.userId,
    required this.productId,
    required this.quantity,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.product,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'],
      userId: json['userId'],
      productId: json['productId'],
      quantity: json['quantity'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      product: Product.fromJson(json['product']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'productId': productId,
      'quantity': quantity,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'product': product.toJson(),
    };
  }
}

class ProductImage {
  final String id;
  final String productId;
  final String image;
  final String status;
  final String createdAt;
  final String updatedAt;

  ProductImage({
    required this.id,
    required this.productId,
    required this.image,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProductImage.fromJson(Map<String, dynamic> json) {
    return ProductImage(
      id: json['id'] ?? '',
      productId: json['productId'] ?? '',
      image: json['image'] ?? '',
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'image': image,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

class Product {
  final String id;
  final String name;
  final String salePrice;
  final String discount;
  final String gst;
  final String unit;
  final List<ProductImage> productImages;

  Product({
    required this.id,
    required this.name,
    required this.salePrice,
    required this.discount,
    required this.gst,
    required this.unit,
    required this.productImages,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      salePrice: json['salePrice'].toString(),
      discount: json['discount'].toString(),
      gst: json['gst'].toString(),
      unit: json['unit'] ?? '',
      productImages: (json['product_image'] as List<dynamic>? ?? [])
          .map((img) => ProductImage.fromJson(img))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'salePrice': salePrice,
      'discount': discount,
      'gst': gst,
      'unit': unit,
      'product_image': productImages.map((e) => e.toJson()).toList(),
    };
  }
}
