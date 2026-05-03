import 'package:flutter/material.dart';
import 'package:toku/screens/login_screen.dart';

// SplashScreen is the first screen users see when opening the app
// It shows the app logo/branding and automatically goes to login after 3 seconds
class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

// This class manages the state for SplashScreen
// We need state because we have to wait 3 seconds before navigating
class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // initState runs once when the widget is created
    // We use it to start our timer
    _navigateToLogin();
  }

  // This function waits 3 seconds then goes to login screen
  void _navigateToLogin() {
    // Future.delayed creates a timer
    // Duration(seconds: 3) means wait 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      // mounted check makes sure the widget is still on screen
      // This prevents errors if user closes app during the 3 seconds
      if (mounted) {
        // Navigator.pushReplacement removes splash from back stack
        // User cannot press back button to return to splash
        // Now goes to Login screen instead of Home
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold provides the basic app structure
    return Scaffold(
      // Background color matches the rest of the app (cream color)
      backgroundColor: const Color(0xffFEF6DB),
      body: Center(
        // Column stacks widgets vertically
        child: Column(
          // mainAxisAlignment centers the children vertically on screen
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App name "Toku" in large bold text
            Text(
              "Toku",
              style: TextStyle(
                // Dark brown color matches app theme
                color: Color(0xff46322B),
                // Large font size for app name
                fontSize: 64,
                // Bold makes it stand out
                fontWeight: FontWeight.bold,
              ),
            ),
            // SizedBox adds space between the two text widgets
            const SizedBox(height: 16),
            // Subtitle text below app name
            Text(
              "Learn Japanese",
              style: TextStyle(
                // Same dark brown color
                color: Color(0xff46322B),
                // Smaller than app name
                fontSize: 24,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
