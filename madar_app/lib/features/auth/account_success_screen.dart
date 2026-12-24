import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/design_system/theme/colors.dart';
import '../../core/design_system/theme/spacing.dart';

class AccountSuccessScreen extends StatelessWidget {
  const AccountSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MadarColors.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: MadarSpacing.xl),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
            decoration: BoxDecoration(
              color: MadarColors.surface,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: MadarColors.navy.withValues(alpha: 0.08),
                  blurRadius: 20, offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/images/successfully.png',
                  width: 100, height: 100, fit: BoxFit.contain,
                ),
                const SizedBox(height: MadarSpacing.xl),
                const Text('Account successfully created',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,
                    color: MadarColors.textPrimary),
                  textAlign: TextAlign.center),
                const SizedBox(height: MadarSpacing.sm),
                const Text(
                  'Thank you for your patience and for being with us',
                  style: TextStyle(fontSize: 14, color: MadarColors.textSecondary),
                  textAlign: TextAlign.center),
                const SizedBox(height: MadarSpacing.xl),
                SizedBox(
                  width: 249, height: 62,
                  child: ElevatedButton(
                    onPressed: () => context.go('/home'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: MadarColors.teal,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                      textStyle: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                    child: const Text('Go to Dashboard'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
