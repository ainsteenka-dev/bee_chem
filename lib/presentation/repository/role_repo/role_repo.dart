import 'dart:convert';

import 'package:bee_chem/presentation/model/role_model.dart';
import 'package:http/http.dart'as http;
class RoleRepository{
  
  Future<RoleModel> fetchRoles() async {
    final uri = Uri.parse("https://beechem.ishtech.live/api/roles/apiary-roles");
    final data = await http.get(uri, headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiNzU5MWZjMjg2NjZiNWRiYjQzZmNjMjEwYjhkOWRmMzA4MTdiM2JkNzY4MzI1ODA4OTZmZmY2MGY4MjZkNTY5YzhhMmI1NTg1ZDFlMmRiNWEiLCJpYXQiOjE3NjQ2Njk2ODcuNDU5NTU0LCJuYmYiOjE3NjQ2Njk2ODcuNDU5NTU3LCJleHAiOjE3NjQ3MDIwODcuNDM2NDQsInN1YiI6IjU1Iiwic2NvcGVzIjpbXX0.Y0-i7ln53yncj7tJ3kG0O_-GzepEV1ApThRoewssOwgGBLzYAYLtY5TaTk3Udh8r7i7rqna1tpCjuynd8B8wxqUJO4FPPEsIDQV1CUjQT3aNMtVB6mV1rQrIdYzBWssa9oFBstLF-_yjcNu6y5mmQ_WZzRkIOG1HddGTo82vehFZCs6R00ddiOn-b4ZxZ5rzLeMur-Mh43b-oGqe3-bTslJ3WChpejAi5s50F0B8ttT2Aj26wAYof8Xhoflx488vAJJrQGp9sWmkfIEvg53YHAic-pUdXM1vQSHfcgRGBm0teSdUWdVjitexTtBn0UO0bdqXEQWaQRuoLm2qyNzPvRAi5iGjdvDJM8NA0mlHHL5SHh1W7BwiddXMCGm8ns_PIoDcx_ScFzww_VEJrfKCucoUvBgI0ppBCNhdYVBiMWTx-t8oBjkaVvg26o1dtYjSeuExQyDp0QUPit4nqNf8zi5q06wvfeyInc58uIzNjrNpGlfFc-pgrrl8C9Xez2l7NYxmeLmwEF_oK-Vgbub1aps9YYkaHpgDEQNFdvvCQS3JNUkQbpqeBEHuoMRj3nzjdWBN3Ad-z630CS6ggFbu2ZSlLw0aZWU90mZtV0dEKYA9a14bEkTuykqvF39IVPG0mVUK-weD3ehLqJV0_6z000sEUcZv1tPZ05W1gQ9_09g",
    }

    );
    try{
      if(data.statusCode == 200){
        return RoleModel.fromJson(jsonDecode(data.body));
      }else{
        throw Exception("Error fetching");
      }
    }catch(e){
      throw Exception("Error fetching");
    }
  }
}