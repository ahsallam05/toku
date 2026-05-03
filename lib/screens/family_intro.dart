import 'package:flutter/material.dart';
import 'package:toku/screens/family.dart';

// FamilyIntroScreen is shown before the Family Members list screen
// It gives users a preview of what they will learn
// Uses StatelessWidget because no state changes needed
class FamilyIntroScreen extends StatelessWidget {
  const FamilyIntroScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar with Family category color (green)
      // Shows white back arrow to return to Home
      appBar: AppBar(
        backgroundColor: const Color(0xff558B37),
        title: const Text(
          'Family Members',
          style: TextStyle(color: Colors.white),
        ),
        // White icon theme for back arrow
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      // Full screen background with category color
      backgroundColor: const Color(0xff558B37),
      body: Center(
        child: Column(
          // Center all content vertically and horizontally
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Large emoji representing family
            const Text(
              '👨‍👩‍👧‍👦',
              style: TextStyle(fontSize: 100),
            ),
            // Space between emoji and title
            const SizedBox(height: 24),
            // Category name in large white bold text
            const Text(
              'Family Members',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            // Space between title and subtitle
            const SizedBox(height: 16),
            // Subtitle explaining what user will learn
            const Text(
              'Learn family member words in Japanese',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
              textAlign: TextAlign.center,
            ),
            // Space before the button
            const SizedBox(height: 48),
            // Start Learning button
            // White background with rounded corners
            ElevatedButton(
              onPressed: () {
                // Navigate to the actual Family list screen
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FamilyMemberPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xff558B37),
                // Rounded corners
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                // Padding inside button
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 16,
                ),
              ),
              child: const Text(
                'Start Learning',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
