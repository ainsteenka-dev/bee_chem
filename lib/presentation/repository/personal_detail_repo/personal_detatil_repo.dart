import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../model/personal_detial_model.dart';
import 'package:http/http.dart'as http;
class PersonalDetailRepo{

  Future<UserDataResponse> fetchPersonalData() async {
    final prefs = await SharedPreferences.getInstance();
    String? tkn = prefs.getString('token');

    final uri = Uri.parse("https://beechem.ishtech.live/api/personnel-details");
    final data = await http.get(uri,
      headers: {
        "Authorization": "Bearer $tkn",
        "Content-Type": "application/json",
      });
print(data.body);
    try{
      if(data.statusCode == 200){
        return UserDataResponse.fromJson(jsonDecode(data.body));
      }else{
        return throw("Error fetching data");
      }
    }catch(e){
       throw("Error fetching data");
    }
  }
}