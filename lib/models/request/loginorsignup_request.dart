class LoginorsignupRequest {
  final String mobile;

  LoginorsignupRequest({required this.mobile});

  Map<String, dynamic> toJson() {
    return {'mobile': mobile};
  }
}
