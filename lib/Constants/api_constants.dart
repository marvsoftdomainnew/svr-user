class ApiConstants {
  // Base URL
  static const String baseUrl =
      "https://hotpink-beaver-970504.hostingersite.com/api/v1";

  // Auth Endpoints
  static const String loginUrl = "$baseUrl/user/login-or-signup";
  static const String profileUrl = "$baseUrl/user/profile";
  static const String updateprofileUrl = "$baseUrl/user/profile/edit-profile";
  static const String products = "$baseUrl/user/products";
  static const String servicesurl = "$baseUrl/user/services";
  static const String bookserviceurl = "$baseUrl/user/service/book-service";
}
