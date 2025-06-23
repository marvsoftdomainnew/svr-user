class GetProfileResponse {
  final bool status;
  final int statusCode;
  final String message;
  final UserData? data;

  GetProfileResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory GetProfileResponse.fromJson(Map<String, dynamic> json) {
    return GetProfileResponse(
      status: json['status'] == true,
      statusCode: int.tryParse(json['statusCode'].toString()) ?? 0,
      message: json['message']?.toString() ?? '',
      data: json['data'] != null ? UserData.fromJson(json['data']) : null,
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

class UserData {
  final String? id;
  final String? name;
  final String? email;
  final String? mobile;
  final String? city;
  final String? buildingName;
  final String? landmark;
  final String? pincode;
  final String? address;
  final String? image;
  final String? emailVerifiedAt;
  final int? isProfileComplete;
  final String? status;
  final String? createdAt;
  final String? updatedAt;

  UserData({
    this.id,
    this.name,
    this.email,
    this.mobile,
    this.city,
    this.buildingName,
    this.landmark,
    this.pincode,
    this.address,
    this.image,
    this.emailVerifiedAt,
    this.isProfileComplete,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id']?.toString(),
      name: json['name']?.toString(),
      email: json['email']?.toString(),
      mobile: json['mobile']?.toString(),
      city: json['city']?.toString(),
      buildingName: json['buildingName']?.toString(),
      landmark: json['landmark']?.toString(),
      pincode: json['pincode']?.toString(),
      address: json['address']?.toString(),
      image: json['image']?.toString(),
      emailVerifiedAt: json['email_verified_at']?.toString(),
      isProfileComplete: json['isProfileComplete'] is int
          ? json['isProfileComplete']
          : int.tryParse(json['isProfileComplete'].toString()),
      status: json['status']?.toString(),
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'mobile': mobile,
      'city': city,
      'buildingName': buildingName,
      'landmark': landmark,
      'pincode': pincode,
      'address': address,
      'image': image,
      'email_verified_at': emailVerifiedAt,
      'isProfileComplete': isProfileComplete,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
