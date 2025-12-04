import 'dart:convert';

class EachUserModel {
  final int id;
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
  final String? createdBy;
  final String? updatedBy;
  final List<RoleDetail>? roleDetails;
  final List<String>? apiaryRoleArray;
  final List<String>? roleIds;

  EachUserModel({
    required this.id,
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
    this.createdBy,
    this.updatedBy,
    this.roleDetails,
    this.apiaryRoleArray,
    this.roleIds,
  });

  factory EachUserModel.fromJson(Map<String, dynamic> json) {
    List<String>? parsedRoleIds;

    // Parse role_ids
    if (json['role_ids'] != null) {
      if (json['role_ids'] is String) {
        final roleIdsString = json['role_ids'].toString();

        // Try to decode it directly first (in case it's already properly formatted)
        try {
          parsedRoleIds = (jsonDecode(roleIdsString) as List)
              .map((e) => e.toString())
              .toList();
        } catch (_) {
          // If direct decode fails, try to clean the string
          // Remove the outer quotes and fix escaped quotes
          String cleaned = roleIdsString;

          // If the string starts and ends with quotes, remove them
          if (cleaned.startsWith('"') && cleaned.endsWith('"')) {
            cleaned = cleaned.substring(1, cleaned.length - 1);
          }

          // Unescape the quotes
          cleaned = cleaned.replaceAll(r'\"', '"');

          try {
            parsedRoleIds = (jsonDecode(cleaned) as List)
                .map((e) => e.toString())
                .toList();
          } catch (e) {
            // Last resort: extract numbers using regex
            final matches = RegExp(r'\d+').allMatches(cleaned);
            parsedRoleIds = matches.map((m) => m.group(0)!).toList();
          }
        }
      } else if (json['role_ids'] is List) {
        parsedRoleIds =
            (json['role_ids'] as List).map((e) => e.toString()).toList();
      }
    }

    return EachUserModel(
      id: int.tryParse(json['id'].toString()) ?? 0,
      firstName: json['first_name']?.toString(),
      lastName: json['last_name']?.toString(),
      address: json['address']?.toString(),
      latitude: json['latitude']?.toString(),
      longitude: json['longitude']?.toString(),
      suburb: json['suburb']?.toString(),
      state: json['state']?.toString(),
      postcode: json['postcode']?.toString(),
      country: json['country']?.toString(),
      contactNumber: json['contact_number']?.toString(),
      additionalNotes: json['additional_notes']?.toString(),
      status: json['status']?.toString(),
      createdBy: json['created_by']?.toString(),
      updatedBy: json['updated_by']?.toString(),
      roleDetails: json['role_details'] != null
          ? (json['role_details'] as List)
          .map((e) => RoleDetail.fromJson(e))
          .toList()
          : null,
      apiaryRoleArray: json['apiary_role_array'] != null
          ? (json['apiary_role_array'] as List)
          .map((e) => e.toString())
          .toList()
          : null,
      roleIds: parsedRoleIds,
    );
  }

  static List<String>? _parseRoleIds(dynamic roleIdsData) {
    if (roleIdsData == null) return null;

    if (roleIdsData is List) {
      return roleIdsData.map((e) => e.toString()).toList();
    }

    if (roleIdsData is String) {
      final str = roleIdsData.trim();

      // Handle empty string or JSON array
      if (str.isEmpty) return [];

      try {
        // Try to parse as JSON
        final parsed = jsonDecode(str);
        if (parsed is List) {
          return parsed.map((e) => e.toString()).toList();
        }
        return [parsed.toString()];
      } catch (e) {
        // If it looks like a JSON array string with escaped quotes
        if (str.contains('[') && str.contains(']')) {
          try {
            // Remove escaped quotes and parse
            final cleaned = str.replaceAll(r'\"', '"');
            final match = RegExp(r'\[(.*?)\]').firstMatch(cleaned);
            if (match != null && match.group(1) != null) {
              final items = match.group(1)!.split(',').map((item) {
                return item.trim().replaceAll('"', '').replaceAll("'", '');
              }).toList();
              return items.where((item) => item.isNotEmpty).toList();
            }
          } catch (_) {
            // Fall through
          }
        }

        // Fallback: extract any numbers from the string
        final matches = RegExp(r'\d+').allMatches(str);
        return matches.map((m) => m.group(0)!).toList();
      }
    }

    return [roleIdsData.toString()];
  }
}

class RoleDetail {
  final int id;
  final String role;

  RoleDetail({required this.id, required this.role});

  factory RoleDetail.fromJson(Map<String, dynamic> json) => RoleDetail(
    id: int.tryParse(json['id'].toString()) ?? 0,
    role: json['role_repo']?.toString() ?? '',
  );
}
