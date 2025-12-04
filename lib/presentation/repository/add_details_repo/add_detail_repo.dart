import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../model/add_detail/add_user_model.dart';
import '../../model/add_detail/submit_field_fail.dart';
import '../../model/add_detail/submit_model_response.dart';
import 'package:http/http.dart'as http;
class AddDetailRepo{


  Future<AddUserDetail> addUserDetails(
      String name,
      String address,
      String latitude,
      String longitude,
      String suburb,
      String state,
      String postcode,
      String country,
      String contactNumber,
      int roleIds,
      int status,
      )
  async {
    final prefs = await SharedPreferences.getInstance();
    String? tkn = prefs.getString('token');
    if (tkn == null) throw Exception("Token not found");


    final request = http.MultipartRequest('POST', Uri.parse("https://beechem.ishtech.live/api/personnel-details/add"));

    request.headers['Authorization'] = 'Bearer $tkn';
    request.headers['Accept'] = 'application/json';
    request.fields['first_name'] = name;
    request.fields['address'] = address;
    request.fields['latitude'] = latitude;
    request.fields['longitude'] = longitude;
    request.fields['suburb'] = suburb;
    request.fields['state'] = state;
    request.fields['postcode'] = postcode;
    request.fields['country'] = country;
    request.fields['contact_number'] = contactNumber;
    request.fields['role_ids'] = roleIds.toString();
    request.fields['status'] = status.toString();

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    print("DetailSubmit = ${response.body}");


    print("DetailSubmit = ${response.body}");
    final json = jsonDecode(response.body);
    final String msg = json["message"] ?? false;
    if (response.statusCode == 200 && msg == "Details saved sucecssfully.") {
      return AddUserDetailSuccess(SubmitModelResponse.fromJson(jsonDecode(response.body)));
    } else if(msg.contains("The name already exists!")) {
      return AddUserDetailFail(SubmitFailResponse.fromJson(jsonDecode(response.body)));
    }else{

      
      throw Exception("Unable to submit request. Status code: ${response.statusCode}");
    }
  }

}