# Toku - Learn Japanese

A Flutter Android app for learning basic Japanese vocabulary with audio pronunciation.

## Screens
- Splash Screen
- Login & Register (Firebase Auth)
- Home Page
- Numbers (1-10 in Japanese)
- Family Members
- Colors
- Phrases
- Category Intro Screens (one per category)
- About Screen

## Features
- Audio pronunciation for every word
- Optional login with Firebase
- Guest mode available
- Clean and simple UI

## Setup Instructions
1. Install Flutter SDK from flutter.dev
2. Clone the project
3. Run: flutter pub get
4. Connect an Android device or start an emulator
5. Run: flutter run

## Firebase Setup
1. Create a project at console.firebase.google.com
2. Enable Email/Password Authentication
3. Add Android app with package: com.example.toku
4. Download google-services.json and place in android/app/
5. Run: flutter pub get
6. Run: flutter run

## Dependencies
- firebase_core
- firebase_auth
- cloud_firestore
- audioplayers

## Built With
- Flutter & Dart
- Firebase
