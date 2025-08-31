import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:restro_app/features/sign_up/data/repo/sign_up_repo.dart';
import 'package:restro_app/features/sign_up/logic/sign_up_states.dart';

class SignUpCubit extends Cubit<SignUpStates> {
  final SignUpRepo signUpRepo;
  SignUpCubit(this.signUpRepo) : super(SignUpInitialState());
  TextEditingController userNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController cPasswordController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  
  signUpCubit({required String userName, required String email, required String password, required String cPassword, required String address, required String phone}) async {
      emit(SignUpLoadingState());
    final repo = await signUpRepo.signUpRepo(
      userName: userName,
      email: email,
      password: password,
      cPassword: cPassword,
      address: address,
      phone: phone,
    );
  
    repo.fold(
      (msg) {
        emit(SignUpErrorState(msg));
      },
      (userSignUpResponse) {
        emit(SignUpSuccessState(userSignUpResponse));
      },
    );
  }
}
