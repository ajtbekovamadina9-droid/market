import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:marketplace/feature/auth/widgets/auth_body.dart';
import 'package:marketplace/feature/auth/widgets/remember_me.dart';

import '../widgets/app_text_form_field.dart';
import '../widgets/rich_text_button.dart';

class SingInScreen extends StatelessWidget {
  const SingInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthBody(
      title: 'Welcome',
      textButton: 'Login',
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Text('Please enter your data to continue'),
          Spacer(),
          AppTextFormField(title: 'Username'),
          AppTextFormField(title: 'Password'),
          SizedBox(height: 30,),
          Padding(
            padding: const EdgeInsets.only(left: 200),
            child: Column(
              children: [
                Text('Forgot password?',style: TextStyle(fontSize: 15,fontWeight: .w500,color: Colors.red),),
              ],
            ),
          ),
          SizedBox(height: 40,),
          RememberMe(),
          Spacer(),
          RichTextButton(
            textOne: '',
            textTwo: 'By connecting your account confirm that you agree with our',
            textButton: 'Term and Condition',
          ),
        ],
      ),

    );
  }
}
