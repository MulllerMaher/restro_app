import 'package:restro_app/features/login/data/models/user_login_model.dart';

abstract class LoginStates {}
class LoginInitialState extends LoginStates {}
class LoginLoadingState extends LoginStates {}
class LoginSuccessState extends LoginStates {
  final UserLoginResponse userLoginResponse;
  LoginSuccessState(this.userLoginResponse);
}
class LoginErrorState extends LoginStates {
  final String errorMessage;
  LoginErrorState(this.errorMessage);
}