import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/radius.dart';

enum MissionStateColor { pending, active, completed, rejected }

class StateBadge extends StatelessWidget {
  final String label;
  final MissionStateColor stateColor;

  const StateBadge({
    super.key,
    required this.label,
    required this.stateColor,
  });

  Color _getBackgroundColor() {
    switch (stateColor) {
      case MissionStateColor.pending:
        return MadarColors.warning.withValues(alpha: 0.1);
      case MissionStateColor.active:
        return MadarColors.teal.withValues(alpha: 0.1);
      case MissionStateColor.completed:
        return MadarColors.success.withValues(alpha: 0.1);
      case MissionStateColor.rejected:
        return MadarColors.danger.withValues(alpha: 0.1);
    }
  }

  Color _getTextColor() {
    switch (stateColor) {
      case MissionStateColor.pending:
        return MadarColors.warning;
      case MissionStateColor.active:
        return MadarColors.teal;
      case MissionStateColor.completed:
        return MadarColors.success;
      case MissionStateColor.rejected:
        return MadarColors.danger;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _getBackgroundColor(),
        borderRadius: MadarRadius.borderRadiusRound,
      ),
      child: Text(
        label.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: _getTextColor(),
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}
