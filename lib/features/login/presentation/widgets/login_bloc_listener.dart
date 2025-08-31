import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro_app/core/helper/extentions.dart';
import 'package:restro_app/core/routing/routes.dart';
import 'package:restro_app/features/login/logic/login_cubit.dart';
import 'package:restro_app/features/login/logic/login_states.dart';

class LoginBlocListener extends StatelessWidget {
  const LoginBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginStates>(
      listener: (context, state) {
        if (state is LoginLoadingState) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => Center(child: CircularProgressIndicator()),
          );
        } else if (state is LoginSuccessState) {
          
          Navigator.pop(context);
          context.PushNamed(Routes.home);
         
        } else if (state is LoginErrorState) {
          
          Navigator.pop(context);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('jj'+state.errorMessage)));
        }
      },
      child: SizedBox.shrink(),
    );
  }
}
