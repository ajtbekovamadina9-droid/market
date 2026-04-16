import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:marketplace/feature/auth/presentation/vertification_screen.dart';
import 'package:marketplace/feature/auth/widgets/app_text_form_field.dart';
import 'package:marketplace/feature/auth/widgets/auth_body.dart';
import 'package:marketplace/feature/auth/widgets/rich_text_button.dart';

class NewPasswordScreen extends StatelessWidget {
  const NewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthBody(
      title: 'New Password',
      textButton: 'Reset Password',
      onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> VertificationScreen()));
      },
      body: Column(
          children: [
            Spacer(),
        AppTextFormField(title: 'Password'),
        AppTextFormField(title: 'Confirm Password'),
        Spacer(),
        RichTextButton(textOne: '', textTwo: 'Please write your new password.', textButton: '')
      ]),
    );
  }
}
