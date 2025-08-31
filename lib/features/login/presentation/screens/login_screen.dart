import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro_app/core/theming/styles.dart';
import 'package:restro_app/core/widgets/custom_text_button.dart';
import 'package:restro_app/core/widgets/custom_text_form_field.dart';
import 'package:restro_app/features/login/logic/login_cubit.dart';
import 'package:restro_app/features/login/presentation/widgets/dont_have-acc.dart';
import 'package:restro_app/features/login/presentation/widgets/login_bloc_listener.dart';
import 'package:restro_app/features/login/presentation/widgets/login_form.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            children: [
              SizedBox(height: 20),
              Image.asset(
                'assets/images/onboarding_culinary_hunter.png',
                height: 33,
                width: 200,
              ),
              SizedBox(height: 80),
              LoginForm(),
              SizedBox(height: 20),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'Forgot password?',
                  style: TextStyles.rubik13W500Medium,
                ),
              ),
              SizedBox(height: 20),
              CustomTextButton(
                text: 'Login',
                onPressed: () {
                  if (context.read<LoginCubit>().formKey.currentState!.validate()) {
                    context.read<LoginCubit>().logincubit(
                      userData: context.read<LoginCubit>().userDataController.text,
                      password: context.read<LoginCubit>().passwordController.text,
                    );
                  }
                },
              ),
              SizedBox(height: 20),
              DontHaveAccSignUp(),
              LoginBlocListener(),
            ],
          ),
        ),
      ),
    );
  }
}
