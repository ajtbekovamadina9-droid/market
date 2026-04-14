import 'package:flutter/cupertino.dart';
import 'package:marketplace/feature/auth/widgets/app_text_form_field.dart';
import 'package:marketplace/feature/auth/widgets/auth_body.dart';
import 'package:marketplace/feature/auth/widgets/image_body.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthBody(
      title: 'Forgot Password',
      textButton: 'Confirm Mail',
      body: Column(
        mainAxisAlignment: .center,
        children: [
          ImageBody(),
          AppTextFormField(title: 'Username')
        ],
      ),
    );
  }
}
