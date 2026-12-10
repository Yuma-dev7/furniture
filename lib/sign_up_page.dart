import 'package:flutter/material.dart';
import 'barre_menu.dart';

// page créer un compte
class SignUpPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      appBar: barreMenu(context),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 40),
        child: Center(
          // carte blanche
          child: Container(
            constraints: BoxConstraints(maxWidth: 440), // largeur max
            padding: EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // titre
                Center(
                  child: Text(
                    'Create Account',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
                  ),
                ),
                SizedBox(height: 12),
                Center(
                  child: Text(
                    'Fill your information below or register\nwith your social account.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Color(0xFF8A8A8A)),
                  ),
                ),
                SizedBox(height: 30),

                // champ name
                Text('Name', style: TextStyle(fontSize: 14)),
                SizedBox(height: 8),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'John Doe',
                    hintStyle: TextStyle(color: Color(0xFFA0A0A0), fontSize: 14),
                    filled: true,
                    fillColor: Color(0xFFF2F2F2),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 18),

                // champ email
                Text('Email', style: TextStyle(fontSize: 14)),
                SizedBox(height: 8),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'example@gmail.com',
                    hintStyle: TextStyle(color: Color(0xFFA0A0A0), fontSize: 14),
                    filled: true,
                    fillColor: Color(0xFFF2F2F2),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 18),

                // champ password
                Text('Password', style: TextStyle(fontSize: 14)),
                SizedBox(height: 8),
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: '****************',
                    hintStyle: TextStyle(color: Color(0xFFA0A0A0), fontSize: 14),
                    filled: true,
                    fillColor: Color(0xFFF2F2F2),
                    suffixIcon: Icon(Icons.visibility_off_outlined, color: Color(0xFF3D3D3D)),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 16),

                // case agree with terms
                Row(
                  children: [
                    // la case cochée
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Color(0xFF3D3D3D),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Icon(Icons.check, color: Colors.white, size: 16),
                    ),
                    SizedBox(width: 10),
                    Text('Agree with ', style: TextStyle(fontSize: 15)),
                    Text(
                      'Terms & Condition',
                      style: TextStyle(fontSize: 15, decoration: TextDecoration.underline),
                    ),
                  ],
                ),
                SizedBox(height: 30),

                // bouton sign up
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/sign-in');
                    },
                    child: Container(
                      width: double.infinity,
                      height: 56,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Color(0xFF3D3D3D),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text('Sign Up', style: TextStyle(fontSize: 18, color: Colors.white)),
                    ),
                  ),
                ),
                SizedBox(height: 34),

                // ligne or sign up with
                Row(
                  children: [
                    Expanded(child: Container(height: 1, color: Color(0xFFE0E0E0))),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text('Or sign up with', style: TextStyle(fontSize: 13, color: Color(0xFF8A8A8A))),
                    ),
                    Expanded(child: Container(height: 1, color: Color(0xFFE0E0E0))),
                  ],
                ),
                SizedBox(height: 34),

                // boutons réseaux sociaux
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Apple
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Color(0xFFE0E0E0)),
                        ),
                        child: Icon(Icons.apple, color: Colors.black, size: 28),
                      ),
                    ),
                    SizedBox(width: 16),
                    // Google
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: Container(
                        width: 56,
                        height: 56,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Color(0xFFE0E0E0)),
                        ),
                        child: Text('G', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF8A8A8A))),
                      ),
                    ),
                    SizedBox(width: 16),
                    // Facebook
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: Container(
                        width: 56,
                        height: 56,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Color(0xFFE0E0E0)),
                        ),
                        child: Text('f', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFFB0B0B0))),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
