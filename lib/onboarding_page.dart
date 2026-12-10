import 'package:flutter/material.dart';
import 'barre_menu.dart';

// PAGE 2 : la présentation (onboarding)
// Sur le web : le téléphone à gauche, le texte à droite
class OnboardingPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: barreMenu(context),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch, // les 2 moitiés prennent toute la hauteur (align-items: stretch)
        children: [
          // ===== MOITIÉ GAUCHE : dégradé + téléphone =====
          // Expanded = prend la moitié de la largeur (comme flex: 1 en CSS)
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.white, Color(0xFFE6E6E6)],
                ),
              ),
              child: Stack(
                alignment: Alignment.center, // tout est centré
                children: [
                  // Le téléphone (dessiné avec des Container)
                  Container(
                    width: 250,
                    height: 500,
                    padding: EdgeInsets.all(6), // épaisseur du bord noir
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(40),
                    ),
                    // L'écran gris du téléphone
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color(0xFFD9D9D9),
                        borderRadius: BorderRadius.circular(34),
                      ),
                      alignment: Alignment.topCenter,
                      // L'encoche noire en haut de l'écran
                      child: Container(
                        width: 70,
                        height: 20,
                        margin: EdgeInsets.only(top: 10),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),

                  // L'anneau (une ellipse un peu penchée)
                  Transform.rotate(
                    angle: -0.15, // inclinaison
                    child: Container(
                      width: 420,
                      height: 90,
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xFF9A9A9A)),
                        borderRadius: BorderRadius.all(Radius.elliptical(210, 45)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ===== MOITIÉ DROITE : texte + boutons =====
          Expanded(
            child: Stack(
              children: [
                // Bouton "Skip" en haut à droite
                Positioned(
                  top: 24,
                  right: 32,
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/sign-in');
                      },
                      child: Text('Skip', style: TextStyle(fontSize: 15)),
                    ),
                  ),
                ),

                // Le contenu, centré verticalement
                Padding(
                  padding: EdgeInsets.all(60),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center, // centré en hauteur
                    crossAxisAlignment: CrossAxisAlignment.start, // aligné à gauche
                    children: [
                      // Titre : Text.rich permet de mettre plusieurs styles dans un même texte
                      Text.rich(
                        TextSpan(
                          style: TextStyle(
                            fontSize: 44,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E1E1E),
                            height: 1.2,
                          ),
                          children: [
                            TextSpan(text: 'Wishlist: Where Your\n'),
                            TextSpan(
                              text: "Home's Dreams",
                              style: TextStyle(color: Color(0xFF5A5A5A)),
                            ),
                            TextSpan(text: ' Begin'),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),

                      // Petit texte gris (largeur max 420, comme max-width en CSS)
                      Container(
                        constraints: BoxConstraints(maxWidth: 420),
                        child: Text(
                          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt',
                          style: TextStyle(fontSize: 16, color: Color(0xFF8A8A8A), height: 1.5),
                        ),
                      ),
                      SizedBox(height: 50),

                      // Flèche gauche, les 3 points, flèche droite
                      Row(
                        children: [
                          // Flèche retour (rond avec bordure)
                          MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child: GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(context, '/');
                              },
                              child: Container(
                                width: 56,
                                height: 56,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Color(0xFF3D3D3D)),
                                ),
                                child: Icon(Icons.arrow_back, color: Color(0xFF3D3D3D)),
                              ),
                            ),
                          ),
                          SizedBox(width: 28),

                          // Les 3 points (celui du milieu est foncé = page actuelle)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(color: Color(0xFFD0D0D0), shape: BoxShape.circle),
                          ),
                          SizedBox(width: 8),
                          Container(
                            width: 11,
                            height: 11,
                            decoration: BoxDecoration(color: Color(0xFF3D3D3D), shape: BoxShape.circle),
                          ),
                          SizedBox(width: 8),
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(color: Color(0xFFD0D0D0), shape: BoxShape.circle),
                          ),
                          SizedBox(width: 28),

                          // Flèche suivante (rond foncé)
                          MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child: GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(context, '/sign-up');
                              },
                              child: Container(
                                width: 56,
                                height: 56,
                                decoration: BoxDecoration(
                                  color: Color(0xFF3D3D3D),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(Icons.arrow_forward, color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
