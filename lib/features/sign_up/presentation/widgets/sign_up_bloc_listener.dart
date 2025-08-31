import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro_app/core/helper/extentions.dart';
import 'package:restro_app/core/routing/routes.dart';
import 'package:restro_app/features/login/logic/login_cubit.dart';
import 'package:restro_app/features/login/logic/login_states.dart';
import 'package:restro_app/features/sign_up/logic/sign_up_cubit.dart';
import 'package:restro_app/features/sign_up/logic/sign_up_states.dart';

class SignUpBlocListener extends StatelessWidget {
  const SignUpBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpStates>(
      listener: (context, state) {
        if (state is SignUpLoadingState) {
          // Show loading indicator
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => Center(child: CircularProgressIndicator()),
          );
        } else if (state is SignUpSuccessState) {
          // Hide loading indicator and navigate to home screen
          Navigator.pop(context);
          showDialog(context: context, builder: (context) {
            return AlertDialog(
              title: Text('Success'),
              content: Text('Sign Up Successful!'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    context.PushNamed(Routes.login);
                  },
                  child: Text('OK'),
                ),
              ],
            );
          });
         //context.PushNamed(Routes.login);
          //  Navigator.pushReplacementNamed(context, '/home');
        } else if (state is SignUpErrorState) {
          // Hide loading indicator and show error message
          Navigator.pop(context);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errorMessage)));
        }
      },
      child: SizedBox.shrink(),
    );
  }
}
