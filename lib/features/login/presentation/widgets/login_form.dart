import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro_app/core/theming/styles.dart';
import 'package:restro_app/core/widgets/custom_text_form_field.dart';
import 'package:restro_app/features/login/logic/login_cubit.dart';

class LoginForm extends StatefulWidget {
   LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
bool isObsecureText = true;
  

  @override
  Widget build(BuildContext context) {
    return Form(
      key:context.read<LoginCubit>().formKey, 
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Email / phone number',
              style: TextStyles.rubik16W400Regular,
            ),
          ),
          SizedBox(height: 5),
          CustomTextFormField(
            hintText: 'email',
            controller: context.read<LoginCubit>().userDataController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your email';
              }
              return null;
            },
          ),
          SizedBox(height: 20),
          Align(
            alignment: Alignment.centerLeft,
            child: Text('Password', style: TextStyles.rubik16W400Regular),
          ),
          SizedBox(height: 5),
          CustomTextFormField(
            hintText: 'password',
            controller: context.read<LoginCubit>().passwordController,
            isObsecureText: isObsecureText,
            suffixIcon: GestureDetector(
              onTap: () {
                setState(() {
                  isObsecureText = !isObsecureText;
                });
              },
              child: Icon(
                isObsecureText ? Icons.visibility_off : Icons.visibility,
                color: Colors.grey,
              ),
            ),

            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your password';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }
}
