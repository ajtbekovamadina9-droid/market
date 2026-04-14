

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:marketplace/feature/auth/presentation/onboarding.dart';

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
      if(mounted){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Onboarding())
        );
      }
    });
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
