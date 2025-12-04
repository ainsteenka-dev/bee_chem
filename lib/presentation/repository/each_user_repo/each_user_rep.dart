import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:http/http.dart'as http;

import '../../model/each_person_detail.dart';

class EachUserRepo{

  Future<EachUserModel> fetchEachUserData(String userid) async {
    final prefs = await SharedPreferences.getInstance();
    String? tkn = prefs.getString('token');
    final uri = Uri.parse("https://beechem.ishtech.live/api/personnel-details/$userid");
    final data = await http.get(uri, headers: {
      "Authorization": "Bearer $tkn",
      "Content-Type": "application/json",
    });

    print("each user = ${data.body}");

    try {
      if (data.statusCode == 200) {
        final jsonMap = jsonDecode(data.body);
        final userData = jsonMap['data']; // extract nested object
        final userModel = EachUserModel.fromJson(userData);
        print(userModel.firstName); // now prints correctly
        return userModel; // ✅ return the correct object
      } else {
        throw Exception("Error fetching data");
      }
    } catch (e) {
      throw Exception("Error fetching data: $e");
    }
  }

}