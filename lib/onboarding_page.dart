import 'package:flutter/material.dart';
import 'barre_menu.dart';

// page de présentation
class OnboardingPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: barreMenu(context),
      body: Padding(
        padding: EdgeInsets.all(60),
        child: Column(
          children: [
            // bouton skip
            Align(
              alignment: Alignment.centerRight,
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
            SizedBox(height: 20),

            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // texte à gauche
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // titre
                        Text(
                          'Wishlist: Where Your',
                          style: TextStyle(fontSize: 44, fontWeight: FontWeight.bold, color: Color(0xFF1E1E1E)),
                        ),
                        Row(
                          children: [
                            Text(
                              "Home's Dreams",
                              style: TextStyle(fontSize: 44, fontWeight: FontWeight.bold, color: Color(0xFF5A5A5A)),
                            ),
                            Text(
                              ' Begin',
                              style: TextStyle(fontSize: 44, fontWeight: FontWeight.bold, color: Color(0xFF1E1E1E)),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),

                        // description
                        Text(
                          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt',
                          style: TextStyle(fontSize: 16, color: Color(0xFF8A8A8A)),
                        ),
                        SizedBox(height: 50),

                        // flèches et points
                        Row(
                          children: [
                            // flèche retour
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

                            // les 3 points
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

                            // flèche suivante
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
                  SizedBox(width: 60),

                  // image à droite
                  Expanded(
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Color(0xFFEDEDED),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Icon(Icons.weekend, size: 160, color: Color(0xFFBDBDBD)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
