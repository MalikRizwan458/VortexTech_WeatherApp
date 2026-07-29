import 'dart:async';

import 'package:flutter/material.dart';
import 'package:weatherapp/screens/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Navigate after 3 seconds
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff4facfe), Color(0xff00f2fe)],

            begin: Alignment.topCenter,

            end: Alignment.bottomCenter,
          ),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            // App Logo
            Container(
              height: 120,

              width: 120,

              decoration: BoxDecoration(
                color: Colors.white,

                shape: BoxShape.circle,

                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,

                    blurRadius: 20,

                    spreadRadius: 2,
                  ),
                ],
              ),

              child: const Icon(Icons.cloud, size: 70, color: Colors.blue),
            ),

            const SizedBox(height: 25),

            // App Name
            const Text(
              "Weather Pro",

              style: TextStyle(
                fontSize: 34,

                fontWeight: FontWeight.bold,

                color: Colors.white,
              ),
            ),

            const SizedBox(height: 10),

            // Tagline
            const Text(
              "Your Weather Companion",

              style: TextStyle(
                fontSize: 17,

                color: Colors.white70,

                letterSpacing: 1,
              ),
            ),

            const SizedBox(height: 40),

            // Loading Indicator
            const CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
