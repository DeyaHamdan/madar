import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/design_system/theme/colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        context.go('/onboarding');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MadarColors.teal,
      body: Stack(
        children: [
          // ── Organic Wave/Background ──
          Positioned.fill(
            child: Image.asset(
              'assets/images/onboarding/splash_background.png',
              fit: BoxFit.cover,
            ),
          ),
          // ── Centered Logo ──
          Center(
            child: Image.asset(
              'assets/images/splash_logo.png',
              width: 231, // Adjust size based on Figma if needed, current is ~231x239
              height: 239,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}
