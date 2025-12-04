import 'dart:convert';

import 'package:bee_chem/presentation/model/login_fail_esponse.dart';
import 'package:bee_chem/presentation/model/logn/lonin_api_response.dart';
import 'package:http/http.dart'as http;

import '../../model/login_response_model.dart';

class LoginRepository{

  Future<LoginApiResponse> validateLogin(
      String em, String psw
      ) async {
    final url = Uri.parse("https://beechem.ishtech.live/api/login");
    final data = await http.post(url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "email":em,
          "password":psw,
          "mob_user":1
        })

    );
    print("data = $data");
    print("response = ${data.body}");
    final json = jsonDecode(data.body);
    final bool status = json["status"] ?? false;
    print("statusCode = ${status}");
    try{
      if(data.statusCode == 200 && status == true){
        return LoginSuccessResponse(AuthResponse.fromJson(json));

        //return LoginSuccessResponse(AuthResponse.fromJson(jsonDecode(data.body)));
      }else{
        return LoginFail(LoginFailResponse.fromJson(jsonDecode(data.body)));
      }
    }catch(e){
      throw Exception(e);
    }

  }

}