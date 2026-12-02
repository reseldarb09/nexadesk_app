import 'package:flutter/material.dart';
// Pages this screen navigates to
import 'login_screen.dart';
import 'register_screen.dart';

// Page 1: Startup / Home page.
// Stateless because it only displays content and has two navigation buttons.
// main.dart shows this screen whenever no user is logged in.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Gets the app's color palette from the theme set in main.dart
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      // Container gives us a full-screen gradient background
      body: Container(
        width: double.infinity, // fill the whole screen width
        decoration: BoxDecoration(
          // Diagonal gradient: theme blue -> teal -> dark navy
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              colorScheme.primary,
              const Color(0xFF115E59),
              const Color(0xFF0F172A),
            ],
          ),
        ),
        // SafeArea keeps content away from the notch and system bars
        child: SafeArea(
          child: Center(
            // Scrollable so nothing overflows on small screens or in landscape
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              // Limits the width on tablets/web so the layout stays neat (responsive design)
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // ---- App logo: semi-transparent circle with an icon ----
                    Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        // withValues(alpha:) sets opacity (0.14 = mostly transparent white)
                        color: Colors.white.withValues(alpha: 0.14),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.3),
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.layers_rounded,
                        size: 64,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 24), // vertical spacing
                    // ---- Application name ----
                    const Text(
                      'NexaDesk',
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 0.8, // slightly wider letter spacing
                      ),
                    ),
                    const SizedBox(height: 10),
                    // ---- Short tagline describing the app ----
                    Text(
                      'Streamline, organize, and manage your organization’s digital service catalog in real time.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.5, // line spacing for easier reading
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                    ),
                    const SizedBox(height: 44),
                    // ---- White card holding the two main buttons ----
                    Card(
                      elevation: 8, // shadow depth
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          // stretch makes both buttons fill the card width
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Text(
                              'Get Started',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Sign in to manage services or register a new workspace account.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 13,
                                color: Color(0xFF64748B), // grey subtitle
                              ),
                            ),
                            const SizedBox(height: 24),
                            // ---- Button 1: opens the New Account page ----
                            ElevatedButton.icon(
                              onPressed: () {
                                // push() opens the page on top of this one,
                                // so the back arrow returns here
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const RegisterScreen(),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.person_add_alt_1_rounded),
                              label: const Text('New User Account'),
                            ),
                            const SizedBox(height: 14),
                            // ---- Button 2: opens the Login page ----
                            // OutlinedButton gives it a different look from the main button
                            OutlinedButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const LoginScreen(),
                                  ),
                                );
                              },
                              style: OutlinedButton.styleFrom(
                                minimumSize: const Size.fromHeight(50), // button height
                                side: BorderSide(
                                  color: colorScheme.primary,
                                  width: 1.5,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              icon: const Icon(Icons.login_rounded),
                              label: const Text(
                                'Login',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}