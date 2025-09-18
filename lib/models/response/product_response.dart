class ProductResponse {
  final bool status;
  final int statusCode;
  final String message;
  final List<Product> data;

  ProductResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory ProductResponse.fromJson(Map<String, dynamic> json) {
    return ProductResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data:
          (json['data'] as List<dynamic>)
              .map((e) => Product.fromJson(e))
              .toList(),
    );
  }
}

class Product {
  final String id;
  final String name;
  final String salePrice;
  final String discount;
  final String? description; // <-- yaha fix
  final List<String> productImage;

  Product({
    required this.id,
    required this.name,
    required this.salePrice,
    required this.discount,
    this.description,
    required this.productImage,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      salePrice: json['salePrice'].toString(),
      discount: json['discount']?.toString() ?? '',
      description: json['description']?.toString(), // null ko allow kiya
      productImage:
          (json['product_image'] as List?)
              ?.map((e) => e['image'].toString())
              .toList() ??
          [],
    );
  }
}
