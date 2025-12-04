class SubmitModelResponse {
  final bool status;
  final int id;
  final String message;

  SubmitModelResponse({
    required this.status,
    required this.id,
    required this.message,
  });

  factory SubmitModelResponse.fromJson(Map<String, dynamic> json) {
    return SubmitModelResponse(
      status: json['status'] ?? false,
      id: json['id'] ?? 0,
      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'id': id,
      'message': message,
    };
  }
}
