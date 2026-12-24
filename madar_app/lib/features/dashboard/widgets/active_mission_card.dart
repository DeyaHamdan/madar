import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/design_system/theme/colors.dart';
import '../../../core/design_system/theme/spacing.dart';
import '../../../core/design_system/widgets/state_badge.dart';

/// Active mission card showing current approved mission details.
class ActiveMissionCard extends StatelessWidget {
  final VoidCallback onTrackLive;

  const ActiveMissionCard({super.key, required this.onTrackLive});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SvgPicture.asset(
                    'assets/icons/active_mission_icon.svg',
                    width: 24,
                    height: 24,
                    colorFilter: const ColorFilter.mode(
                      MadarColors.navy, BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text('Active Mission',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,
                      color: MadarColors.navy)),
                ],
              ),
              const StateBadge(
                label: 'Approved',
                stateColor: MissionStateColor.active,
              ),
            ],
          ),
          const SizedBox(height: MadarSpacing.md),
          const Text('Amman Downtown',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,
              color: MadarColors.textPrimary)),
          const SizedBox(height: MadarSpacing.sm),
          // Time row
          const Row(
            children: [
              Icon(Icons.access_time, size: 16, color: MadarColors.textSecondary),
              SizedBox(width: 6),
              Text('Today, 10:15 AM - 10:45 AM',
                style: TextStyle(fontSize: 13, color: MadarColors.textSecondary)),
            ],
          ),
          const SizedBox(height: MadarSpacing.xs),
          // Location row
          const Row(
            children: [
              Icon(Icons.location_on_outlined, size: 16, color: MadarColors.textSecondary),
              SizedBox(width: 6),
              Text('31.9539° N, 35.9106° E',
                style: TextStyle(fontSize: 13, color: MadarColors.textSecondary)),
            ],
          ),
          const SizedBox(height: MadarSpacing.md),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: OutlinedButton.icon(
              onPressed: onTrackLive,
              icon: const Icon(Icons.my_location, size: 18),
              label: const Text('Track Live'),
              style: OutlinedButton.styleFrom(
                foregroundColor: MadarColors.teal,
                side: const BorderSide(color: MadarColors.teal),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
                textStyle: const TextStyle(
                  fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
