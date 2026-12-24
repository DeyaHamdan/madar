import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/design_system/theme/colors.dart';
import '../../core/design_system/theme/spacing.dart';

class VerificationCodeScreen extends StatelessWidget {
  final String nextRoute;

  const VerificationCodeScreen({super.key, required this.nextRoute});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MadarColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: MadarSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: MadarSpacing.sm),
              _backButton(context),
              const SizedBox(height: MadarSpacing.xxl),
              // Phone OTP section
              const Text('Enter the verification code',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500,
                  color: MadarColors.textPrimary)),
              const SizedBox(height: MadarSpacing.sm),
              const Text('+962777777777',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500,
                  color: MadarColors.teal)),
              const SizedBox(height: MadarSpacing.lg),
              _otpRow(),
              const SizedBox(height: MadarSpacing.section),
              // Email OTP section
              const Text('Enter the verification code',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500,
                  color: MadarColors.textPrimary)),
              const SizedBox(height: MadarSpacing.sm),
              const Text('example@gmail.com',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500,
                  color: MadarColors.teal)),
              const SizedBox(height: MadarSpacing.lg),
              _otpRow(),
              const Spacer(),
              _tealButton('Verify', () => context.push(nextRoute)),
              const SizedBox(height: MadarSpacing.md),
              Center(child: TextButton(onPressed: () {},
                child: const Text('Resend Code',
                  style: TextStyle(fontSize: 14, color: MadarColors.textSecondary)))),
              const SizedBox(height: MadarSpacing.md),
            ],
          ),
        ),
      ),
    );
  }

  Widget _backButton(BuildContext context) {
    return GestureDetector(
      onTap: () => context.pop(),
      child: Container(
        width: 62, height: 62,
        decoration: BoxDecoration(shape: BoxShape.circle,
          border: Border.all(color: MadarColors.border, width: 1.5)),
        child: const Icon(Icons.arrow_back, color: MadarColors.navy, size: 24),
      ),
    );
  }

  Widget _otpRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(6, (i) => Container(
        width: 38, height: 55, alignment: Alignment.center,
        decoration: BoxDecoration(
          color: MadarColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: MadarColors.border),
          boxShadow: [BoxShadow(color: MadarColors.navy.withValues(alpha: 0.05),
            blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Text(i == 0 ? '7' : '',
          style: const TextStyle(fontSize: 24, color: MadarColors.textPrimary)),
      )),
    );
  }

  Widget _tealButton(String label, VoidCallback onPressed) {
    return Center(child: SizedBox(width: 249, height: 62,
      child: ElevatedButton(onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: MadarColors.teal, foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        child: Text(label))));
  }
}
