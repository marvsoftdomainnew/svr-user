class LoginorsignupRequest {
  final String mobile;

  LoginorsignupRequest({required this.mobile});

  // Converts the model to a Map for the request body
  Map<String, dynamic> toJson() {
    return {'mobile': mobile};
  }
}
