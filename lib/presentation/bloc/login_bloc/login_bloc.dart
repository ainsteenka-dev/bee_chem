import 'package:bee_chem/presentation/model/logn/lonin_api_response.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../repository/login_repo/login_repository.dart';

part 'login_state.dart';
part 'login_event.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState>{
  bool status = false;
  final LoginRepository loginRepository;
  LoginBloc(this.loginRepository):super(ValidateEventState("", "",false)){
    on<ValidateLoginEvent>((event , emit) async {
      try{
        if(event.un.isNotEmpty && event.pw.isNotEmpty){
          if(isValidEmail(event.un)==true){
            final result = await loginRepository.validateLogin(
                event.un, event.pw
            );
            if(result is LoginSuccessResponse){
              final prefs = await SharedPreferences.getInstance();
              await prefs.setString('token', result.authResponse.accessToken);
              if(event.rememberMe == true){
                await prefs.setString('email', event.un);
                await prefs.setString('password', event.pw);
              }else{
                await prefs.setString('email', "");
                await prefs.setString('password', "");
              }
              status = true;
              emit(ValidateEventState("SUCCESS", "", false));
            }
            else if(result is LoginFail){
              emit(ValidateEventState("",result.loginFailResponse.message, false));
            }
          }else{
            emit(ValidateEventState("", "Not a valid email",false));
          }


        }else{
          emit(ValidateEventState("", "Empty fields not allowed",false));
        }
      }catch(e){
        print(e);
        emit(ValidateEventState("", "Login Failed",false));
      }

    });

    on<StartLoadingEvent>((event , emit){
      if(event.loadStatus == true){
        emit(LoadingLoginState(true));
      }
    });
  }
}

bool isValidEmail(String email) {
  if (email.isEmpty) return false;

  final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z0-9]{2,}$'
  );
  if (!email.contains('@')) return false;
  if (email.startsWith('@') || email.endsWith('@')) return false;
  if (email.contains('..')) return false;
  if (email.length > 254) return false;

  return emailRegex.hasMatch(email);
}