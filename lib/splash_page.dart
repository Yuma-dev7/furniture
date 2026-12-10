import 'package:flutter/material.dart';
import 'barre_menu.dart';

// PAGE 1 : l'écran de démarrage avec le logo
class SplashPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: barreMenu(context), // la barre de menu en haut
      body: MouseRegion(
        cursor: SystemMouseCursors.click, // curseur "main" sur toute la page
        child: GestureDetector(
          behavior: HitTestBehavior.opaque, // tout l'écran est cliquable
          // Quand on clique sur la page, on passe à la page suivante
          onTap: () {
            Navigator.pushNamed(context, '/onboarding');
          },

          // Stack = on empile les éléments les uns sur les autres
          // (comme position: absolute en CSS)
          child: Stack(
            children: [
              // Cercle en haut à droite (il dépasse de l'écran)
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

              // Cercle en bas à gauche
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

              // Le logo au centre
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min, // la ligne prend juste la place nécessaire
                  children: [
                    // Rond foncé avec un canapé dedans
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: Color(0xFF3D3D3D),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.weekend, color: Colors.white, size: 36),
                    ),
                    SizedBox(width: 16), // espace entre le rond et le texte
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
