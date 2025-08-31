import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:restro_app/core/widgets/custom_text_button.dart';

import 'package:restro_app/features/on_boarding/presentation/widgets/already_have_acc_login.dart';
import 'package:restro_app/features/sign_up/logic/sign_up_cubit.dart';
import 'package:restro_app/features/sign_up/presentation/widgets/sign_up_bloc_listener.dart';
import 'package:restro_app/features/sign_up/presentation/widgets/sign_up_form.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 10),
                Image.asset(
                  'assets/images/onboarding_culinary_hunter.png',
                  height: 33,
                  width: 200,
                ),
            
                SignUpForm(),
            
                SizedBox(height: 20),
                CustomTextButton(text: 'Sign Up', onPressed: () {
                  if (context.read<SignUpCubit>().formKey.currentState!.validate()) {
                    context.read<SignUpCubit>().signUpCubit(
                      userName: context.read<SignUpCubit>().userNameController.text,
                      email: context.read<SignUpCubit>().emailController.text,
                      password: context.read<SignUpCubit>().passwordController.text,
                      cPassword: context.read<SignUpCubit>().cPasswordController.text,
                      address: context.read<SignUpCubit>().addressController.text,
                      phone: context.read<SignUpCubit>().phoneController.text,
                    );
                  }
                }),
                SizedBox(height: 1),
                AlreadyHaveAccLogin(),
                SignUpBlocListener(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
