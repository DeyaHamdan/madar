import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/design_system/theme/colors.dart';
import '../../../core/design_system/theme/spacing.dart';

/// Row of 3 stats cards: Total Requests, Active, Completed.
class StatsRow extends StatelessWidget {
  const StatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: _StatCard(
          label: 'Total Requests', value: '6',
          iconAsset: 'assets/icons/total_requests_icon.svg', color: MadarColors.navy)),
        const SizedBox(width: MadarSpacing.sm),
        const Expanded(child: _StatCard(
          label: 'Active', value: '1',
          iconAsset: 'assets/icons/active_mission_icon.svg', color: MadarColors.teal)),
        const SizedBox(width: MadarSpacing.sm),
        const Expanded(child: _StatCard(
          label: 'Completed', value: '5',
          iconAsset: 'assets/icons/completed_icon.svg', color: MadarColors.success)),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final String iconAsset;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.iconAsset,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(MadarSpacing.md),
      decoration: BoxDecoration(
        color: MadarColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: MadarColors.navy.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          SvgPicture.asset(
            iconAsset,
            width: 24,
            height: 24,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          ),
          const SizedBox(height: MadarSpacing.sm),
          Text(value, style: TextStyle(
            fontSize: 24, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(
            fontSize: 11, color: MadarColors.textSecondary),
            textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
