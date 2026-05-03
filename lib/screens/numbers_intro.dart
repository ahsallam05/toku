import 'package:flutter/material.dart';
import 'package:toku/screens/number.dart';

// NumbersIntroScreen is shown before the Numbers list screen
// It gives users a preview of what they will learn
// Uses StatelessWidget because no state changes needed
class NumbersIntroScreen extends StatelessWidget {
  const NumbersIntroScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar with Numbers category color (orange)
      // Shows white back arrow to return to Home
      appBar: AppBar(
        backgroundColor: const Color(0xffEF9235),
        title: const Text(
          'Numbers',
          style: TextStyle(color: Colors.white),
        ),
        // White icon theme for back arrow
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      // Full screen background with category color
      backgroundColor: const Color(0xffEF9235),
      body: Center(
        child: Column(
          // Center all content vertically and horizontally
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Large emoji representing numbers
            const Text(
              '🔢',
              style: TextStyle(fontSize: 100),
            ),
            // Space between emoji and title
            const SizedBox(height: 24),
            // Category name in large white bold text
            const Text(
              'Numbers',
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
              'Learn numbers 1 to 10 in Japanese',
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
                // Navigate to the actual Numbers list screen
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Numbers()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xffEF9235),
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
