import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../core/design_system/theme/colors.dart';
import '../../core/design_system/theme/spacing.dart';

class RegisterPersonalInfoScreen extends StatelessWidget {
  const RegisterPersonalInfoScreen({super.key});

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
              const SizedBox(height: MadarSpacing.lg),
              Center(
                child: Image.asset(
                  'assets/images/logo_madar.png',
                  width: 261, height: 127, fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: MadarSpacing.xxl),
              const Text('Enter date of birth',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500,
                  color: MadarColors.textPrimary)),
              const SizedBox(height: MadarSpacing.md),
              _lightField(svgIcon: 'assets/icons/calendar_icon.svg',
                hint: 'DD/MM/YYYY', keyboardType: TextInputType.datetime),
              const SizedBox(height: MadarSpacing.xl),
              const Text('Enter your national card ID No',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500,
                  color: MadarColors.textPrimary)),
              const SizedBox(height: MadarSpacing.md),
              _lightField(svgIcon: 'assets/icons/id_card_icon.svg',
                hint: 'National ID', keyboardType: TextInputType.number),
              const Spacer(),
              _tealButton('Next', () => context.push('/auth/signup/contact')),
              const SizedBox(height: MadarSpacing.xl),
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

  Widget _lightField({required String svgIcon, required String hint,
      TextInputType keyboardType = TextInputType.text}) {
    return Container(
      decoration: BoxDecoration(
        color: MadarColors.surface, borderRadius: BorderRadius.circular(12),
        border: Border.all(color: MadarColors.border),
        boxShadow: [BoxShadow(color: MadarColors.navy.withValues(alpha: 0.05),
          blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: TextField(
        keyboardType: keyboardType,
        style: const TextStyle(color: MadarColors.textPrimary, fontSize: 16),
        decoration: InputDecoration(
          prefixIcon: Padding(padding: const EdgeInsets.all(12),
            child: SvgPicture.asset(svgIcon, width: 26, height: 26,
              colorFilter: const ColorFilter.mode(
                MadarColors.textDisabled, BlendMode.srcIn))),
          hintText: hint,
          hintStyle: const TextStyle(color: MadarColors.textDisabled, fontSize: 16),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        ),
      ),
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
