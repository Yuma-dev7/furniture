import 'package:flutter/material.dart';
import 'barre_menu.dart';

// page de démarrage
class SplashPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: barreMenu(context),
      body: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque, // toute la page est cliquable
          // clic = page suivante
          onTap: () {
            Navigator.pushNamed(context, '/onboarding');
          },

          child: Stack(
            children: [
              // cercle en haut à droite
              Positioned(
                top: -150,
                right: -120,
                child: Container(
                  width: 400,
                  height: 400,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Color(0xFFDDDDDD)),
                  ),
                ),
              ),

              // cercle en bas à gauche
              Positioned(
                bottom: -250,
                left: -200,
                child: Container(
                  width: 650,
                  height: 650,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Color(0xFFDDDDDD)),
                  ),
                ),
              ),

              // logo
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // rond avec le canapé
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: Color(0xFF3D3D3D),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.weekend, color: Colors.white, size: 36),
                    ),
                    SizedBox(width: 16),
                    Text(
                      'Furniture.',
                      style: TextStyle(
                        fontSize: 44,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2B2B2B),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
