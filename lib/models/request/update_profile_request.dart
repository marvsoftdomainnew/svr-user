class UpdateProfileRequest {
  final String name;
  final String email;
  final String city;
  final String buildingName;
  final String landmark;
  final String pincode;
  final String address;
  final String image;

  UpdateProfileRequest({
    required this.name,
    required this.email,
    required this.city,
    required this.buildingName,
    required this.landmark,
    required this.pincode,
    required this.address,
    required this.image,
  });

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "email": email,
      "city": city,
      "buildingName": buildingName,
      "landmark": landmark,
      "pincode": pincode,
      "address": address,
      "image": image,
    };
  }
}
