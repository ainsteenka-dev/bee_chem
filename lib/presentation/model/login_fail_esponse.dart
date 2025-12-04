class LoginFailResponse {
  final bool status;
  final String message;

  LoginFailResponse({
    required this.status,
    required this.message,
  });

  factory LoginFailResponse.fromJson(Map<String, dynamic> json) {
    return LoginFailResponse(
      status: json['status'] as bool? ?? false,
      message: (json['message'] ?? "Login failed").toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
    };
  }

  @override
  String toString() {
    return 'LoginFailResponse(status: $status, message: $message)';
  }
}
