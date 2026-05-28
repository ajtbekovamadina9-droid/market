import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:marketplace/feature/auth/presentation/forgot_password_screen.dart';
import 'package:marketplace/feature/auth/presentation/vertification_screen.dart';
import 'package:marketplace/feature/auth/widgets/auth_body.dart';
import 'package:marketplace/feature/auth/widgets/red_text.dart';
import 'package:marketplace/feature/auth/widgets/remember_me.dart';
import 'package:marketplace/feature/main/presentation/home_screen.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../widgets/app_text_form_field.dart';
import '../widgets/rich_text_button.dart';

class SingInScreen extends StatefulWidget {
  const SingInScreen({super.key});

  @override
  State<SingInScreen> createState() => _SingInScreenState();
}

class _SingInScreenState extends State<SingInScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final SupabaseClient client = Supabase.instance.client;
  final _key = GlobalKey<FormState>();

  void singIn() async {
    try {
      if (_key.currentState!.validate()) {
        final response = await client.auth.signInWithPassword(
          password: passwordController.text,
            email: emailController.text,
        );

        if (response.user != null && context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(backgroundColor: Colors.green,
              content: Text('Регистрация прошла успешна')));
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HomeScreen()),
          );
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(
          backgroundColor: Colors.red, content: Text('Регистрация провалено')));
    }
  }
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return AuthBody(
      title: 'Welcome',
      textButton: 'Login',
      onPressed: (){
        singIn();
      },
      body: Form(
        key: _key,
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text('Please enter your data to continue'),
            Spacer(),
            AppTextFormField(title: 'Username',
              controller: emailController,
              validator: (value) {
                if (value!.isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },),
            AppTextFormField(title: 'Password',
              controller: passwordController,
              validator: (value) {
                if (value!.isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.only(left: 200),
              child: Column(
                children: [
                  RedText(title: 'Forgot password?',
                    onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> ForgotPasswordScreen()));
                  },),
                ],
              ),
            ),
            SizedBox(height: 40),
            RememberMe(),
            Spacer(),
            RichTextButton(
              textOne: '',
              textTwo:
                  'By connecting your account confirm that you agree with our',
              textButton: 'Term and Condition',

            ),
          ],
        ),
      ),
    );
  }
}
