import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:marketplace/feature/auth/presentation/sing_in_screen.dart';
import 'package:marketplace/feature/auth/presentation/vertification_screen.dart';
import 'package:marketplace/feature/auth/widgets/app_text_form_field.dart';
import 'package:marketplace/feature/auth/widgets/auth_body.dart';
import 'package:marketplace/feature/auth/widgets/remember_me.dart';
import 'package:marketplace/feature/test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SingUpScreen extends StatefulWidget {
  const SingUpScreen({super.key});

  @override
  State<SingUpScreen> createState() => _SingUpScreenState();
}

class _SingUpScreenState extends State<SingUpScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final SupabaseClient client = Supabase.instance.client;
  final _key = GlobalKey<FormState>();

  void signUp() async {
    try {
      if (_key.currentState!.validate()) {
        final response = await client.auth.signUp(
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
  Widget build(BuildContext context) {
    return AuthBody(
      title: 'Sign up',
      textButton: 'Sign up',
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context)=> VertificationScreen()));
        signUp();
      },
      body: Form(
        key: _key,
        child: Column(
          mainAxisAlignment: .center,
          children: [
            AppTextFormField(
              title: 'Username',
              controller: nameController,
              validator: (value) {
                if (value!.isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },
            ),
            AppTextFormField(
              title: 'Password',
              controller: passwordController,
              validator: (value) {
                if (value!.isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },
            ),
            AppTextFormField(
              title: 'Email Address',
              controller: emailController,
              validator: (value) {
                if (value!.isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },
            ),
            RememberMe(),
          ],
        ),
      ),
    );
  }
}
