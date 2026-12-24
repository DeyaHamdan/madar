import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Renders the exported Figma step indicator SVG for the current step.
/// Each SVG contains "Step X of 5" text and 5 dots (active = teal, inactive = grey).
class WizardTimeline extends StatelessWidget {
  /// 1-indexed step number (1..5).
  final int currentStep;
  final int totalSteps;

  const WizardTimeline({
    super.key,
    required this.currentStep,
    this.totalSteps = 5,
  });

  @override
  Widget build(BuildContext context) {
    final svgPath = 'assets/images/step$currentStep.svg';
    return SvgPicture.asset(
      svgPath,
      height: 28,
      fit: BoxFit.contain,
    );
  }
}
