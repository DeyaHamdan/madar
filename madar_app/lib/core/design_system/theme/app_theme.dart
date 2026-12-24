import 'package:flutter/material.dart';
import 'colors.dart';
import 'typography.dart';
import 'spacing.dart';
import 'radius.dart';

class MadarTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: MadarColors.navy,
        primary: MadarColors.navy,
        secondary: MadarColors.teal,
        surface: MadarColors.surface,
        error: MadarColors.danger,
      ),
      scaffoldBackgroundColor: MadarColors.background,
      textTheme: MadarTypography.textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: MadarColors.surface,
        foregroundColor: MadarColors.navy,
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: MadarColors.navy,
          foregroundColor: MadarColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: MadarRadius.borderRadiusMd,
          ),
          padding: const EdgeInsets.symmetric(
            vertical: MadarSpacing.md,
            horizontal: MadarSpacing.lg,
          ),
          textStyle: MadarTypography.textTheme.labelLarge?.copyWith(
            color: MadarColors.surface,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: MadarColors.teal,
          side: const BorderSide(color: MadarColors.teal),
          shape: RoundedRectangleBorder(
            borderRadius: MadarRadius.borderRadiusMd,
          ),
          padding: const EdgeInsets.symmetric(
            vertical: MadarSpacing.md,
            horizontal: MadarSpacing.lg,
          ),
          textStyle: MadarTypography.textTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: MadarColors.surface,
        contentPadding: const EdgeInsets.all(MadarSpacing.md),
        border: OutlineInputBorder(
          borderRadius: MadarRadius.borderRadiusMd,
          borderSide: const BorderSide(color: MadarColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: MadarRadius.borderRadiusMd,
          borderSide: const BorderSide(color: MadarColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: MadarRadius.borderRadiusMd,
          borderSide: const BorderSide(color: MadarColors.teal),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: MadarRadius.borderRadiusMd,
          borderSide: const BorderSide(color: MadarColors.danger),
        ),
      ),
    );
  }
}
