import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:toku/screens/home_page.dart';
import 'package:toku/screens/register_screen.dart';

// LoginScreen lets users sign in with email and password
// It uses StatefulWidget because the screen changes when:
// - User types in text fields
// - Login fails and shows error message
class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

// This class manages the state for LoginScreen
class _LoginScreenState extends State<LoginScreen> {
  // Controllers to get text from the input fields
  // emailController holds what user typed in email field
  final emailController = TextEditingController();
  // passwordController holds what user typed in password field
  final passwordController = TextEditingController();

  // errorMessage stores any error text to show user
  // Empty string means no error to show
  String errorMessage = '';

  // isLoading is true while waiting for Firebase
  // Used to show loading indicator on button
  bool isLoading = false;

  @override
  void dispose() {
    // Clean up controllers when widget is destroyed
    // This prevents memory leaks
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // This function runs when user taps Login button
  // It tries to sign in with Firebase Auth
  Future<void> login() async {
    // setState tells Flutter to rebuild the widget with new values
    setState(() {
      isLoading = true; // Show loading indicator
      errorMessage = ''; // Clear any old error
    });

    try {
      // FirebaseAuth.instance is the Firebase Auth service
      // signInWithEmailAndPassword tries to log user in
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(), // trim removes spaces
        password: passwordController.text.trim(),
      );

      // If we get here, login was successful
      // Navigate to Home page
      // mounted check prevents error if widget was removed
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
      }
    } on FirebaseAuthException catch (e) {
      // FirebaseAuthException means Firebase returned an error
      // setState updates the UI to show the error message
      setState(() {
        // e.message contains Firebase's error description
        errorMessage = e.message ?? 'Login failed';
      });
    } finally {
      // finally runs whether login succeeded or failed
      // Turn off loading indicator
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  // This function runs when user taps "Continue as Guest"
  // It goes to home without logging in
  void continueAsGuest() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomePage()),
    );
  }

  // This function runs when user taps "Register" link
  // It opens the Register screen
  void goToRegister() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RegisterScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Cream background color matching rest of app
      backgroundColor: const Color(0xffFEF6DB),
      // AppBar at top with Login title
      appBar: AppBar(
        // Dark brown color matching app theme
        backgroundColor: const Color(0xff46322B),
        title: const Text(
          'Login',
          style: TextStyle(color: Colors.white),
        ),
      ),
      // Padding adds space around the content
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          // Center the children vertically
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Email text field
            TextField(
              // controller connects to emailController
              controller: emailController,
              // Keyboard shows email type with @ symbol
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                // Light cream fill color
                filled: true,
                fillColor: Color(0xffFFF6DC),
                // Border around the field
                border: OutlineInputBorder(),
              ),
            ),
            // Space between email and password fields
            const SizedBox(height: 16),
            // Password text field
            TextField(
              controller: passwordController,
              // obscureText hides the password with dots
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                filled: true,
                fillColor: Color(0xffFFF6DC),
                border: OutlineInputBorder(),
              ),
            ),
            // Space before login button
            const SizedBox(height: 24),
            // Login button
            // SizedBox makes button full width
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                // onPressed runs login function when tapped
                // If isLoading is true, button is disabled (null)
                onPressed: isLoading ? null : login,
                // Dark brown button color
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff46322B),
                ),
                // Show loading spinner or Login text
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        'Login',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
              ),
            ),
            // Show error message if there is one
            // Visibility widget shows/hides based on condition
            Visibility(
              // visible is true when errorMessage is not empty
              visible: errorMessage.isNotEmpty,
              child: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(
                  errorMessage,
                  // Red color for error text
                  style: const TextStyle(color: Colors.red, fontSize: 14),
                ),
              ),
            ),
            // Space before guest button
            const SizedBox(height: 16),
            // Continue as Guest button
            TextButton(
              onPressed: continueAsGuest,
              child: const Text(
                'Continue as Guest',
                style: TextStyle(
                  color: Color(0xff46322B),
                  fontSize: 16,
                ),
              ),
            ),
            // Space before register link
            const SizedBox(height: 24),
            // Register link at bottom
            GestureDetector(
              // onTap runs when user taps the text
              onTap: goToRegister,
              child: const Text(
                "Don't have an account? Register",
                style: TextStyle(
                  color: Color(0xff46322B),
                  fontSize: 14,
                  // Underline makes it look like a link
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
