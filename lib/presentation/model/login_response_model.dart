class AuthResponse {
  final bool status;
  final String accessToken;
  final String refreshToken;
  final double expiresInSec;
  final User? user;

  AuthResponse({
    required this.status,
    required this.accessToken,
    required this.refreshToken,
    required this.expiresInSec,
    required this.user,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      status: json["status"] ?? false,
      accessToken: json["access_token"]?.toString() ?? "",
      refreshToken: json["refresh_token"]?.toString() ?? "",
      expiresInSec: (json["expires_in_sec"] ?? 0).toDouble(),
      user: json["user"] != null ? User.fromJson(json["user"]) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "access_token": accessToken,
    "refresh_token": refreshToken,
    "expires_in_sec": expiresInSec,
    "user": user?.toJson(),
  };
}

class User {
  final int id;
  final String roleId;
  final String role;
  final String firstName;
  final String? lastName;
  final String profileImageUrl;

  User({
    required this.id,
    required this.roleId,
    required this.role,
    required this.firstName,
    required this.lastName,
    required this.profileImageUrl,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["id"] ?? 0,
      roleId: json["role_id"]?.toString() ?? "",
      role: json["role_repo"]?.toString() ?? "",
      firstName: json["first_name"]?.toString() ?? "",
      lastName: json["last_name"]?.toString(),
      profileImageUrl: json["profile_image_url"]?.toString() ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "role_id": roleId,
    "role_repo": role,
    "first_name": firstName,
    "last_name": lastName,
    "profile_image_url": profileImageUrl,
  };
}
