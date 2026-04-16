

import 'package:flutter/material.dart';
import 'package:marketplace/feature/auth/presentation/sing_in_screen.dart';
import 'package:marketplace/feature/auth/presentation/sing_up_screen.dart';
import 'package:marketplace/feature/auth/widgets/auth_body.dart';

import '../widgets/app_register_button.dart';
import '../widgets/rich_text_button.dart';

class GoogleAuthScreen extends StatefulWidget {
  const GoogleAuthScreen({super.key});

  @override
  State<GoogleAuthScreen> createState() => _GoogleAuthScreenState();
}

class _GoogleAuthScreenState extends State<GoogleAuthScreen> {
  @override
  Widget build(BuildContext context) {
    return AuthBody(
      title: "Let's get started",
      textButton: 'Create an Account',
      onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> SingUpScreen() ));
      },
      body: Column(
        mainAxisAlignment: .center,

        children: [
          Spacer(),
          AppRegisterButton(text: 'Facebook', color: 0xFF4267B2, image: 'assets/images/Facebook.png'),
          AppRegisterButton(text: 'Twitter', color: 0xFF1DA1F2, image: 'assets/images/Twitter.png'),
          AppRegisterButton(text: 'Google', color: 0xFFEA4335, image: 'assets/images/Google.png'),
          Spacer(),

          RichTextButton(
            textOne: '',
            textTwo: 'Already have an account?',
            textButton: 'Sign in',
            onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => SingInScreen()));
            },
          ),

        ],
      ),
    );
  }
}
