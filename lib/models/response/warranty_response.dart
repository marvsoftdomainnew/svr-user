class WarrantyResponse {
  bool status;
  int statusCode;
  String message;
  List<DeliveryData> data;

  WarrantyResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory WarrantyResponse.fromJson(Map<String, dynamic> json) => WarrantyResponse(
        status: json["status"] ?? false,
        statusCode: json["statusCode"] ?? 0,
        message: json["message"] ?? '',
        data: json["data"] == null
            ? []
            : List<DeliveryData>.from(
                json["data"].map((x) => DeliveryData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "statusCode": statusCode,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class DeliveryData {
  String id;
  String orderId;
  String productId;
  String userId;
  String serialNumber;
  String warrantyPolicyId;
  String purchaseDate;
  String warrantyStartDate;
  String warrantyEndDate;
  int isActive;
  String? notes;
  DateTime createdAt;
  DateTime updatedAt;
  WarrantyPolicy warrantyPolicy;
  Product product;

  DeliveryData({
    required this.id,
    required this.orderId,
    required this.productId,
    required this.userId,
    required this.serialNumber,
    required this.warrantyPolicyId,
    required this.purchaseDate,
    required this.warrantyStartDate,
    required this.warrantyEndDate,
    required this.isActive,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
    required this.warrantyPolicy,
    required this.product,
  });

  factory DeliveryData.fromJson(Map<String, dynamic> json) => DeliveryData(
        id: json["id"],
        orderId: json["orderId"],
        productId: json["productId"],
        userId: json["userId"],
        serialNumber: json["serialNumber"],
        warrantyPolicyId: json["warrantyPolicyId"],
        purchaseDate: json["purchaseDate"],
        warrantyStartDate: json["warrantyStartDate"],
        warrantyEndDate: json["warrantyEndDate"],
        isActive: json["isActive"] ?? 0,
        notes: json["notes"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        warrantyPolicy: WarrantyPolicy.fromJson(json["warranty_policy"]),
        product: Product.fromJson(json["product"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "orderId": orderId,
        "productId": productId,
        "userId": userId,
        "serialNumber": serialNumber,
        "warrantyPolicyId": warrantyPolicyId,
        "purchaseDate": purchaseDate,
        "warrantyStartDate": warrantyStartDate,
        "warrantyEndDate": warrantyEndDate,
        "isActive": isActive,
        "notes": notes,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "warranty_policy": warrantyPolicy.toJson(),
        "product": product.toJson(),
      };
}

class WarrantyPolicy {
  String id;
  String name;
  String description;
  String type;
  int duration;
  String termsAndConditions;
  String status;
  DateTime createdAt;
  DateTime updatedAt;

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

  factory WarrantyPolicy.fromJson(Map<String, dynamic> json) => WarrantyPolicy(
        id: json["id"],
        name: json["name"],
        description: json["description"],
        type: json["type"],
        duration: json["duration"],
        termsAndConditions: json["termsAndConditions"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
        "type": type,
        "duration": duration,
        "termsAndConditions": termsAndConditions,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}

class Product {
  String id;
  String categoryId;
  String name;
  int minimumStock;
  String slug;
  String salePrice;
  String discount;
  String gst;
  String unit;
  String? description;
  int freeService;
  String warrantyId;
  String thumbnail;
  List<Specification> specifications;
  String status;
  DateTime createdAt;
  DateTime updatedAt;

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
    required this.warrantyId,
    required this.thumbnail,
    required this.specifications,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        categoryId: json["categoryId"],
        name: json["name"],
        minimumStock: json["minimumStock"],
        slug: json["slug"],
        salePrice: json["salePrice"],
        discount: json["discount"],
        gst: json["gst"],
        unit: json["unit"],
        description: json["description"],
        freeService: json["freeService"] ?? 0,
        warrantyId: json["warrantyId"],
        thumbnail: json["thumbnail"],
        specifications: json["specifications"] == null
            ? []
            : List<Specification>.from(
                json["specifications"].map((x) => Specification.fromJson(x))),
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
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
        "specifications": List<dynamic>.from(specifications.map((x) => x.toJson())),
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}

class Specification {
  String id;
  String title;
  String detail;

  Specification({
    required this.id,
    required this.title,
    required this.detail,
  });

  factory Specification.fromJson(Map<String, dynamic> json) => Specification(
        id: json["id"],
        title: json["title"],
        detail: json["detail"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "detail": detail,
      };
}
