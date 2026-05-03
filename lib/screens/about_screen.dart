import 'package:flutter/material.dart';

// AboutScreen displays information about the Toku app
// Uses StatelessWidget because no state changes needed
class AboutScreen extends StatelessWidget {
  const AboutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Cream background for entire screen
      backgroundColor: const Color(0xffFEF6DB),
      // AppBar with dark brown background
      appBar: AppBar(
        backgroundColor: const Color(0xff46322B),
        title: const Text(
          'About',
          style: TextStyle(color: Colors.white),
        ),
        // White back arrow
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      // SingleChildScrollView allows content to scroll if it doesn't fit
      // Center centers the content horizontally
      body: SingleChildScrollView(
        child: Padding(
          // 20px padding on all sides
          padding: const EdgeInsets.all(20.0),
          child: Column(
            // Center all children horizontally
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Large torii gate emoji at top
              const Text(
                '⛩️',
                style: TextStyle(fontSize: 80),
              ),
              // Space between emoji and app name
              const SizedBox(height: 16),
              // App name in bold dark brown
              const Text(
                'Toku',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff46322B),
                ),
              ),
              // Space between app name and subtitle
              const SizedBox(height: 8),
              // Subtitle in grey
              const Text(
                'Learn Japanese',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              // Space before divider
              const SizedBox(height: 24),
              // Divider line to separate sections
              const Divider(
                color: Colors.grey,
                thickness: 1,
              ),
              // Space after divider
              const SizedBox(height: 24),
              // Section title: About the App
              const Align(
                // Align to left
                alignment: Alignment.centerLeft,
                child: Text(
                  'About the App',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff46322B),
                  ),
                ),
              ),
              // Space between title and description
              const SizedBox(height: 12),
              // Description text about the app
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Toku is a simple Japanese learning app designed '
                  'to help beginners learn basic Japanese vocabulary. '
                  'The app covers numbers, family members, colors, '
                  'and common phrases with audio pronunciation.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
              ),
              // Space before divider
              const SizedBox(height: 24),
              // Divider line
              const Divider(
                color: Colors.grey,
                thickness: 1,
              ),
              // Space after divider
              const SizedBox(height: 24),
              // Section title: What You Can Learn
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'What You Can Learn',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff46322B),
                  ),
                ),
              ),
              // Space between title and list
              const SizedBox(height: 16),
              // Row 1: Numbers
              _buildFeatureRow('🔢', 'Numbers 1 to 10'),
              // Space between rows
              const SizedBox(height: 10),
              // Row 2: Family
              _buildFeatureRow('👨‍👩‍👧', 'Family member words'),
              // Space between rows
              const SizedBox(height: 10),
              // Row 3: Colors
              _buildFeatureRow('🎨', 'Color names'),
              // Space between rows
              const SizedBox(height: 10),
              // Row 4: Phrases
              _buildFeatureRow('💬', 'Common phrases'),
              // Space before divider
              const SizedBox(height: 24),
              // Divider line
              const Divider(
                color: Colors.grey,
                thickness: 1,
              ),
              // Space after divider
              const SizedBox(height: 24),
              // Section title: Version
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Version',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff46322B),
                  ),
                ),
              ),
              // Space between title and version text
              const SizedBox(height: 12),
              // Version number
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Version 1.0.0',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ),
              // Bottom padding for scroll space
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  // Helper method to build feature rows with emoji and text
  // Takes emoji string and text string as parameters
  Widget _buildFeatureRow(String emoji, String text) {
    return Align(
      // Align row to left
      alignment: Alignment.centerLeft,
      child: Row(
        children: [
          // Emoji with fixed size
          Text(
            emoji,
            style: const TextStyle(fontSize: 24),
          ),
          // Space between emoji and text
          const SizedBox(width: 12),
          // Feature text in dark brown
          Text(
            text,
            style: const TextStyle(
              fontSize: 15,
              color: Color(0xff46322B),
            ),
          ),
        ],
      ),
    );
  }
}
