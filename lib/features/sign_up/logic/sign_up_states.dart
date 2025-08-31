
import 'package:restro_app/features/sign_up/data/models/sign_up_model.dart';

abstract class SignUpStates {}
class SignUpInitialState extends SignUpStates {}
class SignUpLoadingState extends SignUpStates {}
class SignUpSuccessState extends SignUpStates {
  final UserSignUpResponse userSignUpResponse;
  SignUpSuccessState(this.userSignUpResponse);
}
class SignUpErrorState extends SignUpStates {
  final String errorMessage;
  SignUpErrorState(this.errorMessage);
}