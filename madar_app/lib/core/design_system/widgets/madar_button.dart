import 'package:flutter/material.dart';
import '../theme/colors.dart';

enum MadarButtonType { primary, secondary }

class MadarButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final MadarButtonType type;
  final bool isLoading;

  const MadarButton({
    super.key,
    required this.label,
    this.onPressed,
    this.type = MadarButtonType.primary,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    if (type == MadarButtonType.secondary) {
      return OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2, color: MadarColors.teal),
              )
            : Text(label),
      );
    }

    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      child: isLoading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2, color: MadarColors.surface),
            )
          : Text(label),
    );
  }
}
