import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/service_screen.dart';

// main() is async because Firebase initialization returns a Future
void main() async {
  // Must be called first so Flutter's engine is ready before async work runs
  WidgetsFlutterBinding.ensureInitialized();
  // Connects the app to the Firebase project (uses google-services.json / config files)
  await Firebase.initializeApp();
  runApp(const NexaDeskApp());
}

// Root widget of the app. Stateless because the auth state is handled by StreamBuilder below
class NexaDeskApp extends StatelessWidget {
  const NexaDeskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NexaDesk',
      // Hides the red "DEBUG" banner in the corner
      debugShowCheckedModeBanner: false,
      // Global theme so colors and styling stay consistent across all pages
      theme: ThemeData(
        // Generates a full color palette from one seed color (dark blue)
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E3A8A),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        // Default look for every TextField/TextFormField (login, register, service forms)
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12), // rounded corners
          ),
          filled: true,
          fillColor: Colors.grey.shade50, // light grey input background
        ),
      ),
      // Decides the first screen based on whether a user is logged in.
      // authStateChanges() emits a new value every time the user logs in or out
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          // Still checking the saved login session: show a loading spinner
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          // A User object exists, so someone is logged in: go to the Service page
          if (snapshot.hasData) {
            return const ServiceScreen();
          }
          // No user logged in: show the Home page (leads to Login / New Account)
          return const HomeScreen();
        },
      ),
    );
  }
}