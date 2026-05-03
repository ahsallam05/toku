import 'package:flutter/material.dart';
import 'package:toku/screens/color.dart';

// ColorsIntroScreen is shown before the Colors list screen
// It gives users a preview of what they will learn
// Uses StatelessWidget because no state changes needed
class ColorsIntroScreen extends StatelessWidget {
  const ColorsIntroScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar with Colors category color (purple)
      // Shows white back arrow to return to Home
      appBar: AppBar(
        backgroundColor: const Color(0xff79359F),
        title: const Text(
          'Colors',
          style: TextStyle(color: Colors.white),
        ),
        // White icon theme for back arrow
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      // Full screen background with category color
      backgroundColor: const Color(0xff79359F),
      body: Center(
        child: Column(
          // Center all content vertically and horizontally
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Large emoji representing colors
            const Text(
              '🎨',
              style: TextStyle(fontSize: 100),
            ),
            // Space between emoji and title
            const SizedBox(height: 24),
            // Category name in large white bold text
            const Text(
              'Colors',
              style: TextStyle(
                color: Colors.white,
                fontSize: 48,
                fontWeight: FontWeight.bold,
              ),
            ),
            // Space between title and subtitle
            const SizedBox(height: 16),
            // Subtitle explaining what user will learn
            const Text(
              'Learn color names in Japanese',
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
                // Navigate to the actual Colors list screen
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ColorsPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xff79359F),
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
