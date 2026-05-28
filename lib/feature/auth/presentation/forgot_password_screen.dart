import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:marketplace/feature/auth/presentation/new_password_screen.dart';
import 'package:marketplace/feature/auth/presentation/vertification_screen.dart';
import 'package:marketplace/feature/auth/widgets/app_text_form_field.dart';
import 'package:marketplace/feature/auth/widgets/auth_body.dart';
import 'package:marketplace/feature/auth/widgets/image_body.dart';
import 'package:marketplace/feature/auth/widgets/rich_text_button.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthBody(
      title: 'Forgot Password',
      textButton: 'Confirm Mail',
      onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> VertificationScreen()));
      },

      body: Column(
        mainAxisAlignment: .center,
        children: [
          SizedBox(height: 40),
          ImageBody(),
          SizedBox(height: 80,),
          AppTextFormField(title: 'Email Address',),
          Spacer(),
          RichTextButton(textOne:'' , textTwo: 'Please write your email to receive a confirmation code to set a new password.', textButton: '')
        ],
      ),
    );
  }
}
