import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:marketplace/feature/auth/presentation/forgot_password_screen.dart';
import 'package:marketplace/feature/auth/presentation/google_auth_screen.dart';
import 'package:marketplace/feature/auth/presentation/new_password_screen.dart';
import 'package:marketplace/feature/auth/presentation/onboarding.dart';

import 'package:device_preview/device_preview.dart';
import 'package:marketplace/feature/auth/presentation/sing_in_screen.dart';
import 'package:marketplace/feature/auth/presentation/sing_up_screen.dart';
import 'package:marketplace/feature/auth/presentation/splash_screen.dart';
import 'package:marketplace/feature/auth/presentation/vertification_screen.dart';
import 'package:marketplace/feature/auth/widgets/remember_me.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {

  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => MyApp(), // Wrap your app
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: const SplashScreen()
    );
  }
}
