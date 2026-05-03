import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:toku/screens/home_page.dart';
import 'package:toku/screens/login_screen.dart';

// RegisterScreen lets users create a new account
// It uses StatefulWidget because the screen changes
// (error messages, loading state)
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

// This class manages the state for RegisterScreen
class _RegisterScreenState extends State<RegisterScreen> {
  // Controllers to get text from input fields
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // errorMessage stores any error text to show user
  String errorMessage = '';

  // isLoading is true while waiting for Firebase
  bool isLoading = false;

  @override
  void dispose() {
    // Clean up controllers when widget is destroyed
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // This function runs when user taps Register button
  // It creates a new account with Firebase Auth
  Future<void> register() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      // createUserWithEmailAndPassword creates a new Firebase account
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      // If we get here, registration was successful
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
      }
    } on FirebaseAuthException catch (e) {
      // Show error message if registration fails
      setState(() {
        errorMessage = e.message ?? 'Registration failed';
      });
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  // This function goes back to Login screen
  void goToLogin() {
    // pushReplacement removes Register from back stack
    // so back button won't return here
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Cream background matching rest of app
      backgroundColor: const Color(0xffFEF6DB),
      appBar: AppBar(
        backgroundColor: const Color(0xff46322B),
        title: const Text(
          'Register',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Email text field
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                filled: true,
                fillColor: Color(0xffFFF6DC),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            // Password text field
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                filled: true,
                fillColor: Color(0xffFFF6DC),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            // Register button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: isLoading ? null : register,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff46322B),
                ),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        'Register',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
              ),
            ),
            // Show error message if there is one
            Visibility(
              visible: errorMessage.isNotEmpty,
              child: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(
                  errorMessage,
                  style: const TextStyle(color: Colors.red, fontSize: 14),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Login link at bottom
            GestureDetector(
              onTap: goToLogin,
              child: const Text(
                'Already have an account? Login',
                style: TextStyle(
                  color: Color(0xff46322B),
                  fontSize: 14,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
