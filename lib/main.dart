import 'package:flutter/material.dart';
import 'splash_page.dart';
import 'onboarding_page.dart';
import 'sign_up_page.dart';
import 'sign_in_page.dart';

// Point de départ de l'application
void main() {
  runApp(MonApplication());
}

class MonApplication extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // enlève le bandeau "DEBUG"
      title: 'Furniture',
      theme: ThemeData(scaffoldBackgroundColor: Colors.white),

      // LES ADRESSES DES PAGES
      // Dans Chrome on peut taper l'adresse directement, par exemple :
      //   http://localhost:8080/#/sign-in
      routes: {
        '/': (context) => SplashPage(),
        '/onboarding': (context) => OnboardingPage(),
        '/sign-up': (context) => SignUpPage(),
        '/sign-in': (context) => SignInPage(),
      },
    );
  }
}
