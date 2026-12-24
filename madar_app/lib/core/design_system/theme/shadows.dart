import 'package:flutter/material.dart';
import 'colors.dart';

class MadarShadows {
  static final List<BoxShadow> softCard = [
    BoxShadow(
      color: MadarColors.navy.withValues(alpha: 0.05),
      blurRadius: 10,
      offset: const Offset(0, 4),
    ),
  ];

  static final List<BoxShadow> navBar = [
    BoxShadow(
      color: MadarColors.navy.withValues(alpha: 0.08),
      blurRadius: 20,
      offset: const Offset(0, -4),
    ),
  ];
}
