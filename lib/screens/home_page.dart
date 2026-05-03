import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:toku/screens/login_screen.dart';
import 'package:toku/screens/about_screen.dart';
// Import intro screens for each category
import 'package:toku/screens/numbers_intro.dart';
import 'package:toku/screens/family_intro.dart';
import 'package:toku/screens/colors_intro.dart';
import 'package:toku/screens/phrases_intro.dart';

// Home_page with new card-based design
// Clean, modern look with rounded cards and consistent styling
class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

// State management for auth state
class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    // Listen to auth changes to update UI
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  // Check login status
  bool get isLoggedIn => FirebaseAuth.instance.currentUser != null;

  // Logout and return to login screen
  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    }
  }

  // Navigate to login for guests
  void goToLogin() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  // Navigate to About screen
  void goToAbout() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AboutScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Cream background for entire screen
      backgroundColor: const Color(0xffFEF6DB),
      // AppBar with Toku title and Learn Japanese subtitle
      appBar: AppBar(
        // Remove back arrow from home page
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xff46322B),
        // Title column with main title and subtitle
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Toku',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            // Small subtitle under main title
            const Text(
              'Learn Japanese',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
          ],
        ),
        // Buttons on the right side of AppBar
        actions: [
          // About button - shows app information
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.white),
            tooltip: 'About',
            onPressed: goToAbout,
          ),
          // Login/Logout button
          isLoggedIn
              ? IconButton(
                  icon: const Icon(Icons.logout, color: Colors.white),
                  tooltip: 'Logout',
                  onPressed: logout,
                )
              : TextButton(
                  onPressed: goToLogin,
                  child: const Text(
                    'Login',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
        ],
      ),
      // Padding around all content for consistent spacing
      body: Padding(
        // 16px padding on all sides as requested
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Numbers category card
            _buildCategoryCard(
              emoji: '🔢',
              title: 'Numbers',
              subtitle: 'Learn 1 to 10',
              color: const Color(0xffEF9235),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return const NumbersIntroScreen();
                }));
              },
            ),
            const SizedBox(height: 16), // Space between cards
            // Family Members category card
            _buildCategoryCard(
              emoji: '👨‍👩‍👧',
              title: 'Family Members',
              subtitle: 'Learn family words',
              color: const Color(0xff558B37),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return const FamilyIntroScreen();
                }));
              },
            ),
            const SizedBox(height: 16),
            // Colors category card
            _buildCategoryCard(
              emoji: '🎨',
              title: 'Colors',
              subtitle: 'Learn color names',
              color: const Color(0xff79359F),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return const ColorsIntroScreen();
                }));
              },
            ),
            const SizedBox(height: 16),
            // Phrases category card
            _buildCategoryCard(
              emoji: '💬',
              title: 'Phrases',
              subtitle: 'Learn common phrases',
              color: const Color(0xff50ADC7),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return const PhrasesIntroScreen();
                }));
              },
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to build consistent category cards
  // Each card has: emoji, title, subtitle, arrow, shadow
  Widget _buildCategoryCard({
    required String emoji,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      // Handle tap on entire card
      onTap: onTap,
      child: Container(
        // Card height as requested: 80px
        height: 80,
        // Rounded corners: 16px border radius
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          // Small shadow for depth
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(51),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        // Padding inside card for content spacing
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            // Left side: Emoji
            Text(
              emoji,
              style: const TextStyle(fontSize: 36),
            ),
            // Space between emoji and text
            const SizedBox(width: 16),
            // Center: Title and subtitle
            Expanded(
              child: Column(
                // Center vertically within card
                mainAxisAlignment: MainAxisAlignment.center,
                // Align text to left
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category name in bold white text
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // Space between title and subtitle
                  const SizedBox(height: 4),
                  // Small white subtitle
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            // Right side: Arrow icon
            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

