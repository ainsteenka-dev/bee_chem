class RoleModel {
  int? id;
  String? role;

  RoleModel({this.id, this.role});

  // From JSON
  factory RoleModel.fromJson(Map<String, dynamic> json) {
    return RoleModel(
      id: json['id'],
      role: json['role_repo'],
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'role_repo': role,
    };
  }
}
