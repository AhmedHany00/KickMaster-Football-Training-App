import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/home.dart'; // Import Home screen
import 'package:flutter_application_1/screens/skills.dart'; // Import Skills screen
import 'package:flutter_application_1/screens/profile.dart'; // Import Profile screen
import 'package:flutter_application_1/screens/bundles.dart'; // Import Bundles screen
import 'package:flutter_application_1/screens/progress.dart'; // Import Progress screen

class FooterWidget extends StatelessWidget {
  const FooterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("Your main content goes here"), // Placeholder content
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Skills'),
          BottomNavigationBarItem(
            icon: Icon(Icons.accessibility),
            label: 'Progress',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.library_books),
            label: 'Bundles', // Added Bundles
          ),
        ],
        onTap: (index) {
          // Handle navigation based on the selected index
          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => HomeScreen(),
              ), // Navigate to HomeScreen
            );
          } else if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SkillsScreen(),
              ), // Navigate to SkillsScreen
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProgressScreen(),
              ), // Navigate to ProgressScreen
            );
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProfileScreen(),
              ), // Navigate to ProfileScreen
            );
          } else if (index == 4) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BundlesScreen(),
              ), // Navigate to BundlesScreen
            );
          }
        },
      ),
    );
  }
}
