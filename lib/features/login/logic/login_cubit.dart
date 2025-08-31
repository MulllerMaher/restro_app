import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro_app/features/login/data/repo/login_repo.dart';
import 'package:restro_app/features/login/logic/login_states.dart';

class LoginCubit extends Cubit<LoginStates> {
  final LoginRepo loginRepo;
  LoginCubit(this.loginRepo) : super(LoginInitialState());
  TextEditingController userDataController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  logincubit({required String userData, required String password}) async {
    final repo = await loginRepo.loginrepo(
      userData: userData,
      password: password,
    );
    emit(LoginLoadingState());
    repo.fold(
      (msg) {
        emit(LoginErrorState(msg));
      },
      (UserLoginResponse) {
        emit(LoginSuccessState(UserLoginResponse));
      },
    );
  }
}
