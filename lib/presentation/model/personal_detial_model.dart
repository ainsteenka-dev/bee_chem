import 'dart:convert';

class UserDataResponse {
  final bool? status;
  final List<UserData>? data;

  UserDataResponse({
    this.status,
    this.data,
  });

  factory UserDataResponse.fromJson(Map<String, dynamic> json) {
    return UserDataResponse(
      status: json['status'],
      data: json['data'] != null
          ? List<UserData>.from(
        json['data'].map((x) => UserData.fromJson(x)),
      )
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data != null
        ? List<dynamic>.from(data!.map((x) => x.toJson()))
        : null,
  };
}

class UserData {
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? address;
  final String? latitude;
  final String? longitude;
  final String? suburb;
  final String? state;
  final String? postcode;
  final String? country;
  final String? contactNumber;
  final String? additionalNotes;
  final String? status;
  final String? roleIds;               // raw string: ["4"] or ["2","3","4"]
  final String? createdBy;
  final String? updatedBy;
  final List<RoleDetail>? roleDetails;
  final List<String>? apiaryRoleArray;

  UserData({
    this.id,
    this.firstName,
    this.lastName,
    this.address,
    this.latitude,
    this.longitude,
    this.suburb,
    this.state,
    this.postcode,
    this.country,
    this.contactNumber,
    this.additionalNotes,
    this.status,
    this.roleIds,
    this.createdBy,
    this.updatedBy,
    this.roleDetails,
    this.apiaryRoleArray,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      address: json['address'],
      latitude: json['latitude']?.toString(),
      longitude: json['longitude']?.toString(),
      suburb: json['suburb'],
      state: json['state'],
      postcode: json['postcode'],
      country: json['country'],
      contactNumber: json['contact_number'],
      additionalNotes: json['additional_notes'],
      status: json['status'],
      roleIds: json['role_ids'], // stored as string in your JSON
      createdBy: json['created_by'],
      updatedBy: json['updated_by'],
      roleDetails: json['role_details'] != null
          ? List<RoleDetail>.from(
        json['role_details'].map((x) => RoleDetail.fromJson(x)),
      )
          : null,
      apiaryRoleArray: json['apiary_role_array'] != null
          ? List<String>.from(json['apiary_role_array'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "first_name": firstName,
    "last_name": lastName,
    "address": address,
    "latitude": latitude,
    "longitude": longitude,
    "suburb": suburb,
    "state": state,
    "postcode": postcode,
    "country": country,
    "contact_number": contactNumber,
    "additional_notes": additionalNotes,
    "status": status,
    "role_ids": roleIds,
    "created_by": createdBy,
    "updated_by": updatedBy,
    "role_details": roleDetails != null
        ? List<dynamic>.from(roleDetails!.map((x) => x.toJson()))
        : null,
    "apiary_role_array": apiaryRoleArray,
  };
}

class RoleDetail {
  final int? id;
  final String? role;

  RoleDetail({
    this.id,
    this.role,
  });

  factory RoleDetail.fromJson(Map<String, dynamic> json) {
    return RoleDetail(
      id: json['id'],
      role: json['role'],
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "role": role,
  };
}
