class FreeServiceBalanceResponse {
  final bool status;
  final int statusCode;
  final String message;
  final FreeServiceBalanceData? data;

  FreeServiceBalanceResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory FreeServiceBalanceResponse.fromJson(Map<String, dynamic> json) {
    return FreeServiceBalanceResponse(
      status: json['status'],
      statusCode: json['statusCode'],
      message: json['message'],
      data:
          json['data'] != null
              ? FreeServiceBalanceData.fromJson(json['data'])
              : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'statusCode': statusCode,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class FreeServiceBalanceData {
  final String id;
  final String orderId;
  final String productId;
  final String userId;
  final int services;
  final String status;
  final String createdAt;
  final String updatedAt;
  final Product product;

  FreeServiceBalanceData({
    required this.id,
    required this.orderId,
    required this.productId,
    required this.userId,
    required this.services,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.product,
  });

  factory FreeServiceBalanceData.fromJson(Map<String, dynamic> json) {
    return FreeServiceBalanceData(
      id: json['id'],
      orderId: json['orderId'],
      productId: json['productId'],
      userId: json['userId'],
      services: json['services'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      product: Product.fromJson(json['product']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderId': orderId,
      'productId': productId,
      'userId': userId,
      'services': services,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'product': product.toJson(),
    };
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
  final String? description;
  final int freeService;
  final String? warrantyId;
  final String thumbnail;
  final String? features;
  final List<Specification> specifications;
  final String? faq;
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
    this.description,
    required this.freeService,
    this.warrantyId,
    required this.thumbnail,
    this.features,
    required this.specifications,
    this.faq,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      categoryId: json['categoryId'],
      name: json['name'],
      minimumStock: json['minimumStock'],
      slug: json['slug'],
      salePrice: json['salePrice'],
      discount: json['discount'],
      gst: json['gst'],
      unit: json['unit'],
      description: json['description'],
      freeService: json['freeService'],
      warrantyId: json['warrantyId'],
      thumbnail: json['thumbnail'],
      features: json['features'],
      specifications:
          json['specifications'] != null
              ? List<Specification>.from(
                json['specifications'].map((x) => Specification.fromJson(x)),
              )
              : [],
      faq: json['faq'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'categoryId': categoryId,
      'name': name,
      'minimumStock': minimumStock,
      'slug': slug,
      'salePrice': salePrice,
      'discount': discount,
      'gst': gst,
      'unit': unit,
      'description': description,
      'freeService': freeService,
      'warrantyId': warrantyId,
      'thumbnail': thumbnail,
      'features': features,
      'specifications': specifications.map((x) => x.toJson()).toList(),
      'faq': faq,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

class Specification {
  final String id;
  final String title;
  final String detail;

  Specification({required this.id, required this.title, required this.detail});

  factory Specification.fromJson(Map<String, dynamic> json) {
    return Specification(
      id: json['id'],
      title: json['title'],
      detail: json['detail'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title, 'detail': detail};
  }
}
