class LoginorsignupResponse {
  final bool status;
  final int statusCode;
  final String message;
  final LoginData? data;

  LoginorsignupResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory LoginorsignupResponse.fromJson(Map<String, dynamic> json) {
    return LoginorsignupResponse(
      status: json['status'] == true,
      statusCode: int.tryParse(json['statusCode'].toString()) ?? 0,
      message: json['message']?.toString() ?? '',
      data: json['data'] != null ? LoginData.fromJson(json['data']) : null,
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

class LoginData {
  final String token;
  final User user;

  LoginData({
    required this.token,
    required this.user,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      token: json['token']?.toString() ?? '',
      user: User.fromJson(json['user'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'user': user.toJson(),
    };
  }
}

class User {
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

  User({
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

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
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
