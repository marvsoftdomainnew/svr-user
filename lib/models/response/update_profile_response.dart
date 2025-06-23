class UpdateProfileResponse {
  final bool status;
  final int statusCode;
  final String message;
  final UserData data;

  UpdateProfileResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory UpdateProfileResponse.fromJson(Map<String, dynamic> json) {
    return UpdateProfileResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: UserData.fromJson(json['data']),
    );
  }
}

class UserData {
  final String id;
  final String name;
  final String email;
  final String mobile;
  final String city;
  final String buildingName;
  final String landmark;
  final String pincode;
  final String address;
  final String? image;
  final String? emailVerifiedAt;
  final bool isProfileComplete;
  final String status;
  final String createdAt;
  final String updatedAt;

  UserData({
    required this.id,
    required this.name,
    required this.email,
    required this.mobile,
    required this.city,
    required this.buildingName,
    required this.landmark,
    required this.pincode,
    required this.address,
    this.image,
    this.emailVerifiedAt,
    required this.isProfileComplete,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      mobile: json['mobile'],
      city: json['city'],
      buildingName: json['buildingName'],
      landmark: json['landmark'],
      pincode: json['pincode'],
      address: json['address'],
      image: json['image'],
      emailVerifiedAt: json['email_verified_at'],
      isProfileComplete: json['isProfileComplete'].toString() == "1" || json['isProfileComplete'] == true,
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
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
