import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro_app/core/theming/styles.dart';
import 'package:restro_app/core/widgets/custom_text_form_field.dart';
import 'package:restro_app/features/sign_up/logic/sign_up_cubit.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  bool isObsecureText = true;
  @override
  Widget build(BuildContext context) {
    return Form(
      key: context.read<SignUpCubit>().formKey,
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text('Username', style: TextStyles.rubik16W400Regular),
          ),
          SizedBox(height: 5),
          CustomTextFormField(
            hintText: 'userName',
          controller: context.read<SignUpCubit>().userNameController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your username';
              }
              return null;
            },
          ),
          SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Email',
              style: TextStyles.rubik16W400Regular,
            ),
          ),
          SizedBox(height: 5),
          CustomTextFormField(
            hintText: 'email',
            controller: context.read<SignUpCubit>().emailController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your email';
              }
              return null;
            },
          ),
          SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Text('Your address', style: TextStyles.rubik16W400Regular),
          ),
          SizedBox(height: 5),
          CustomTextFormField(
            hintText: 'address',
           controller: context.read<SignUpCubit>().addressController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your address';
              }
              return null;
            },
          ),
           SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Text('phone', style: TextStyles.rubik16W400Regular),
          ),
          SizedBox(height: 5),
          CustomTextFormField(
            hintText: 'phone',
           controller: context.read<SignUpCubit>().phoneController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your phone';
              }
              return null;
            },
          ),
          SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Text('Password', style: TextStyles.rubik16W400Regular),
          ),
          SizedBox(height: 5),
          CustomTextFormField(
            hintText: 'password',
            controller: context.read<SignUpCubit>().passwordController,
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
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Confirm Password',
              style: TextStyles.rubik16W400Regular,
            ),
          ),
          SizedBox(height: 5),
          CustomTextFormField(
            hintText: 'confirm password',
            controller: context.read<SignUpCubit>().cPasswordController,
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
                return 'Please enter your confirm password';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }
}
