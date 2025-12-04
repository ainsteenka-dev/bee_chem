part of 'login_bloc.dart';
abstract class LoginEvent{}

class ValidateLoginEvent extends LoginEvent{
  String un;
  String pw;
  bool rememberMe;
  ValidateLoginEvent(this.un, this.pw, this.rememberMe);
}

class StartLoadingEvent extends LoginEvent{
  bool loadStatus;
  StartLoadingEvent(this.loadStatus);
}