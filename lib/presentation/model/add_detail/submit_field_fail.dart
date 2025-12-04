class SubmitFailResponse {
  final String message;
  final Errors errors;

  SubmitFailResponse({
    required this.message,
    required this.errors,
  });

  factory SubmitFailResponse.fromJson(Map<String, dynamic> json) {
    return SubmitFailResponse(
      message: json['message'] as String,
      errors: Errors.fromJson(json['errors'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'errors': errors.toJson(),
    };
  }

  @override
  String toString() {
    return 'NameExistsResponse(message: $message, errors: $errors)';
  }
}

class Errors {
  final List<String> firstName;

  Errors({
    required this.firstName,
  });

  factory Errors.fromJson(Map<String, dynamic> json) {
    return Errors(
      firstName: List<String>.from(json['first_name'] as List),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'first_name': firstName,
    };
  }

  @override
  String toString() {
    return 'Errors(firstName: $firstName)';
  }
}