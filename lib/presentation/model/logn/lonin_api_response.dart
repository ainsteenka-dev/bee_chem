import '../login_fail_esponse.dart';
import '../login_response_model.dart';

sealed class LoginApiResponse{}

class LoginSuccessResponse extends LoginApiResponse{
  final AuthResponse authResponse;
  LoginSuccessResponse(this.authResponse);
}

class LoginFail extends LoginApiResponse{
  final LoginFailResponse loginFailResponse;
  LoginFail(this.loginFailResponse);
}