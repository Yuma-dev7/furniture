import 'package:flutter/material.dart';
import 'splash_page.dart';
import 'onboarding_page.dart';
import 'sign_up_page.dart';
import 'sign_in_page.dart';

// lancement de l'appli
void main() {
  runApp(MonApplication());
}

class MonApplication extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // sans le bandeau debug
      title: 'Furniture',
      theme: ThemeData(scaffoldBackgroundColor: Colors.white),

      // les pages et leurs adresses
      routes: {
        '/': (context) => SplashPage(),
        '/onboarding': (context) => OnboardingPage(),
        '/sign-up': (context) => SignUpPage(),
        '/sign-in': (context) => SignInPage(),
      },
    );
  }
}
