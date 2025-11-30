import 'dart:async';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, '/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // REVISI: Background SPLASH jadi BLACK
      backgroundColor: Colors.black, 
      body: Center(
        child: Image.asset(
          'assets/logotdh.png',
          width: 150,
          height: 150,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(
              Icons.sentiment_satisfied_alt_outlined, 
              size: 100, 
              color: Color(0xFFCEE5D6) 
            );
          },
        ),
      ),
    );
  }
}