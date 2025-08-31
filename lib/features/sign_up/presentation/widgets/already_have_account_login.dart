import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:restro_app/core/helper/extentions.dart';
import 'package:restro_app/core/routing/routes.dart';
import 'package:restro_app/core/theming/styles.dart';

class AlreadyHaveAccountLogin extends StatelessWidget {
  const AlreadyHaveAccountLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Dont have an account?',
          style: GoogleFonts.rubik(fontSize: 14, fontWeight: FontWeight.w400),
        ),
        TextButton(
          onPressed: () {
            context.PushNamed(Routes.login);
          },
          child: Text('Login', style: TextStyles.rubik14W400RegularOrange),
        ),
      ],
    );
  }
}
