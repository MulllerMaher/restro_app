import 'package:flutter/material.dart';

import 'package:restro_app/core/helper/extentions.dart';
import 'package:restro_app/core/routing/routes.dart';

import 'package:restro_app/core/theming/styles.dart';
import 'package:restro_app/core/widgets/custom_text_button.dart';
import 'package:restro_app/features/on_boarding/presentation/widgets/already_have_acc_login.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 5),
              Image.asset(
                'assets/images/onboarding_culinary_hunter.png',
                height: 33,
                width: 200,
              ),

              Image.asset(
                'assets/images/onboardingimage.png',
                height: 355,
                width: 355,
              ),

              Text('Food quality', style: TextStyles.rubik26W500Medium),
              SizedBox(height: 5),
              Text(
                "Enjoy high-quality food made with fresh ingredients, rich flavors, and great \n attention to detail",
                textAlign: TextAlign.center,
                style: TextStyles.rubik16W400Regular,
              ),
              SizedBox(height: 20),
              //textbuttonhere
              CustomTextButton(
                text: 'Sign Up',
                onPressed: () {
                  context.PushNamed(Routes.signUp);
                },
              ),
              AlreadyHaveAccLogin(),
            ],
          ),
        ),
      ),
    );
  }
}
