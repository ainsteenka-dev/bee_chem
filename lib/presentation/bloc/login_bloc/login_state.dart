part of 'login_bloc.dart';

abstract class LoginState{}

class ValidateEventState extends LoginState{
  String succMsg;
  String failMsg;
  bool loginStatus;
  ValidateEventState(this.succMsg, this.failMsg, this.loginStatus);
}

class LoadingLoginState extends LoginState{
  bool loginStatus;
  LoadingLoginState(this.loginStatus);
}