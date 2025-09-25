class ProductDetailsResponse {
  final bool status;
  final int statusCode;
  final String message;
  final ProductDetailsData data;

  ProductDetailsResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory ProductDetailsResponse.fromJson(Map<String, dynamic> json) {
    return ProductDetailsResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: ProductDetailsData.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "status": status,
      "statusCode": statusCode,
      "message": message,
      "data": data.toJson(),
    };
  }
}

class ProductDetailsData {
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
  final String warrantyId;
  final String thumbnail;
  final String? features;
  final List<Specification> specifications;
  final List<ProductImage> productImages;
  final WarrantyPolicy? warrantyPolicy;

  ProductDetailsData({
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
    required this.warrantyId,
    required this.thumbnail,
    this.features,
    required this.specifications,
    required this.productImages,
    this.warrantyPolicy,
  });

  factory ProductDetailsData.fromJson(Map<String, dynamic> json) {
    return ProductDetailsData(
      id: json['id'] ?? '',
      categoryId: json['categoryId'] ?? '',
      name: json['name'] ?? '',
      minimumStock: json['minimumStock'] ?? 0,
      slug: json['slug'] ?? '',
      salePrice: json['salePrice'] ?? '',
      discount: json['discount'] ?? '',
      gst: json['gst'] ?? '',
      unit: json['unit'] ?? '',
      description: json['description'],
      freeService: json['freeService'] ?? 0,
      warrantyId: json['warrantyId'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
      features: json['features'],
      specifications: (json['specifications'] as List<dynamic>?)
              ?.map((e) => Specification.fromJson(e))
              .toList() ??
          [],
      productImages: (json['product_image'] as List<dynamic>?)
              ?.map((e) => ProductImage.fromJson(e))
              .toList() ??
          [],
      warrantyPolicy: json['warranty_policy'] != null
          ? WarrantyPolicy.fromJson(json['warranty_policy'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "categoryId": categoryId,
      "name": name,
      "minimumStock": minimumStock,
      "slug": slug,
      "salePrice": salePrice,
      "discount": discount,
      "gst": gst,
      "unit": unit,
      "description": description,
      "freeService": freeService,
      "warrantyId": warrantyId,
      "thumbnail": thumbnail,
      "features": features,
      "specifications": specifications.map((e) => e.toJson()).toList(),
      "product_image": productImages.map((e) => e.toJson()).toList(),
      "warranty_policy": warrantyPolicy?.toJson(),
    };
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

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "detail": detail,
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
      "id": id,
      "productId": productId,
      "image": image,
      "status": status,
      "created_at": createdAt,
      "updated_at": updatedAt,
    };
  }
}

class WarrantyPolicy {
  final String id;
  final String name;
  final String description;
  final String type;
  final int duration;
  final String termsAndConditions;
  final String status;
  final String createdAt;
  final String updatedAt;

  WarrantyPolicy({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.duration,
    required this.termsAndConditions,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory WarrantyPolicy.fromJson(Map<String, dynamic> json) {
    return WarrantyPolicy(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      type: json['type'] ?? '',
      duration: json['duration'] ?? 0,
      termsAndConditions: json['termsAndConditions'] ?? '',
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "description": description,
      "type": type,
      "duration": duration,
      "termsAndConditions": termsAndConditions,
      "status": status,
      "created_at": createdAt,
      "updated_at": updatedAt,
    };
  }
}
