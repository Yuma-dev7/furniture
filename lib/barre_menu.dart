import 'package:flutter/material.dart';

// BARRE DE MENU affichée en haut de chaque page.
// Chaque bouton ouvre directement une page grâce à son adresse (voir main.dart).
AppBar barreMenu(BuildContext context) {
  return AppBar(
    backgroundColor: Colors.white,
    elevation: 0,
    scrolledUnderElevation: 0,
    automaticallyImplyLeading: false, // pas de flèche retour automatique
    shape: Border(bottom: BorderSide(color: Color(0xFFE0E0E0))), // trait gris en bas
    title: Text(
      'Furniture.',
      style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2B2B2B)),
    ),
    actions: [
      TextButton(
        onPressed: () {
          Navigator.pushNamed(context, '/');
        },
        style: TextButton.styleFrom(foregroundColor: Color(0xFF3D3D3D)),
        child: Text('1. Splash'),
      ),
      TextButton(
        onPressed: () {
          Navigator.pushNamed(context, '/onboarding');
        },
        style: TextButton.styleFrom(foregroundColor: Color(0xFF3D3D3D)),
        child: Text('2. Onboarding'),
      ),
      TextButton(
        onPressed: () {
          Navigator.pushNamed(context, '/sign-up');
        },
        style: TextButton.styleFrom(foregroundColor: Color(0xFF3D3D3D)),
        child: Text('3. Create Account'),
      ),
      TextButton(
        onPressed: () {
          Navigator.pushNamed(context, '/sign-in');
        },
        style: TextButton.styleFrom(foregroundColor: Color(0xFF3D3D3D)),
        child: Text('4. Sign In'),
      ),
      SizedBox(width: 16),
    ],
  );
}
