

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:marketplace/feature/auth/presentation/onboarding.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});


  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 3),(){
      _redirect();
    });
  }
  void _redirect() async{
    try{
      final session = await Supabase.instance.client.auth.currentSession;
      if(!mounted) return;
      if(session != null){
        Navigator.pushReplacementNamed(context, '/home');
      } else
        Navigator.pushReplacementNamed(context, '/login');
    }catch (e) {
      if(!mounted) return;
      ScaffoldMessenger.of(context,).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFF9775FA),
          image: DecorationImage(image: AssetImage('assets/images/Laza.png')
          ),
        ),
      ),
    );
  }
}
