import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/design_system/theme/colors.dart';
import '../../../domain/models/mission_history_item.dart';
import '../../../domain/models/mission_request.dart';

class HistoryMissionCard extends StatelessWidget {
  final MissionHistoryItem mission;
  final VoidCallback onTap;

  const HistoryMissionCard({
    super.key,
    required this.mission,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: MadarColors.navy.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    mission.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: MadarColors.navy,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Mission ID: ${mission.id}',
                    style: TextStyle(
                      fontSize: 12,
                      color: MadarColors.navy.withValues(alpha: 0.5),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _InfoRow(
                    iconPath: mission.droneIconPath,
                    text: mission.providerName,
                    isSvg: true,
                  ),
                  const SizedBox(height: 8),
                  _InfoRow(
                    icon: Icons.location_on_outlined,
                    text: mission.location,
                  ),
                  const SizedBox(height: 8),
                  _InfoRow(
                    icon: Icons.calendar_today_outlined,
                    text: '${mission.date} • ${mission.time}',
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _StatusBadge(status: mission.status),
                const SizedBox(height: 12),
                if (mission.imageUrl != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      mission.imageUrl!,
                      width: 76,
                      height: 76,
                      fit: BoxFit.cover,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData? icon;
  final String? iconPath;
  final String text;
  final bool isSvg;

  const _InfoRow({
    this.icon,
    this.iconPath,
    required this.text,
    this.isSvg = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (isSvg && iconPath != null)
          SizedBox(
            width: 14,
            height: 14,
            child: SvgPicture.asset(
              iconPath!,
              colorFilter: const ColorFilter.mode(MadarColors.teal, BlendMode.srcIn),
            ),
          )
        else if (icon != null)
          Icon(icon, size: 14, color: MadarColors.teal),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              color: MadarColors.navy.withValues(alpha: 0.7),
            ),
          ),
        ),
      ],
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final MissionState status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;
    String label;

    switch (status) {
      case MissionState.pending:
        bgColor = const Color(0xFFFEF9C3);
        textColor = const Color(0xFF854D0E);
        label = 'Pending';
        break;
      case MissionState.approved:
        bgColor = const Color(0xFFDCFCE7);
        textColor = const Color(0xFF166534);
        label = 'Approved';
        break;
      case MissionState.active:
        bgColor = const Color(0xFFF3E8FF);
        textColor = const Color(0xFF6B21A8);
        label = 'In Progress';
        break;
      case MissionState.completed:
        bgColor = const Color(0xFFF3F4F6);
        textColor = const Color(0xFF374151);
        label = 'Completed';
        break;
      case MissionState.rejected:
        bgColor = const Color(0xFFFEE2E2);
        textColor = const Color(0xFF991B1B);
        label = 'Rejected';
        break;
      default:
        bgColor = Colors.grey.shade200;
        textColor = Colors.grey.shade700;
        label = 'Draft';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}
