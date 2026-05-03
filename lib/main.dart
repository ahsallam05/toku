import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:toku/screens/splash_screen.dart';

// Main entry point of the app
// The 'async' keyword is needed because Firebase initialization takes time
void main() async {
  // This ensures Flutter is ready before we do platform stuff
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase with the platform-specific settings
  // This connects the app to Firebase services
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Start the app after Firebase is ready
  runApp(TokuApp());
}

class TokuApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // SplashScreen is the first screen users see
    // It shows for 3 seconds then automatically goes to Home page
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}
