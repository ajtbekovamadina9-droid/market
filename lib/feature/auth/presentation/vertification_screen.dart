import 'package:flutter/material.dart';
import 'package:marketplace/feature/auth/widgets/app_text_form_field2.dart';
import 'package:marketplace/feature/auth/widgets/auth_body.dart';
import 'package:marketplace/feature/auth/widgets/image_body.dart';
import 'package:marketplace/feature/auth/widgets/rich_text_button.dart';

import '../widgets/app_text_form_field.dart';

class VertificationScreen extends StatelessWidget {
  const VertificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthBody(
        title: 'Verification Code',
        textButton: 'Confirm Code',
        body: Column(
          mainAxisSize: .min,
          children: [
            ImageBody(),
            Spacer(),
            Row(
              children:  [
                AppTextFormField2(),
                AppTextFormField2(),
                AppTextFormField2(),
                AppTextFormField2()],
            ),

            Spacer(),
            RichTextButton(textOne: '', textButton: '00:20 ',textTwo: 'resend confirmation code.', )
          ],
        )
    );
  }
}
