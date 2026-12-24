import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../domain/models/mission_request.dart';

class MissionStatusHeader extends StatelessWidget {
  final MissionState status;

  const MissionStatusHeader({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color contentColor;
    String iconPath;
    String title;
    String message;

    switch (status) {
      case MissionState.pending:
        bgColor = const Color(0xFFFEF3C7);
        contentColor = const Color(0xFF92400E);
        iconPath = 'assets/icons/mission_status/pending_review_icon.svg';
        title = 'Pending Review';
        message = 'Request Submitted\nYour mission is under review.\nYou will be notified once approved.';
        break;
      case MissionState.approved:
        bgColor = const Color(0xFFD1FAE5);
        contentColor = const Color(0xFF065F46);
        iconPath = 'assets/icons/mission_status/approved_check_icon.svg';
        title = 'Request Approved';
        message = 'Payment required to confirm your mission.';
        break;
      case MissionState.rejected:
        bgColor = const Color(0xFFFEE2E2);
        contentColor = const Color(0xFF991B1B);
        iconPath = 'assets/icons/mission_status/rejected_x_icon.svg';
        title = 'Request Rejected';
        message = 'Payment required to confirm your mission.'; // Figma shows this same message in Rejected screenshot (media__1777674570170)
        break;
      case MissionState.completed:
        bgColor = const Color(0xFFE5E7EB);
        contentColor = const Color(0xFF374151);
        iconPath = 'assets/icons/mission_status/completed_check_icon.svg';
        title = 'Mission Completed';
        message = 'Payment required to confirm your mission.'; // Figma shows this same message in Completed screenshot (media__1777672648862)
        break;
      default:
        bgColor = Colors.grey.shade100;
        contentColor = Colors.grey.shade700;
        iconPath = 'assets/icons/mission_status/pending_review_icon.svg';
        title = 'Unknown Status';
        message = '';
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                iconPath,
                width: 24,
                height: 24,
                colorFilter: ColorFilter.mode(contentColor, BlendMode.srcIn),
              ),
              const SizedBox(width: 10),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: contentColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: contentColor.withValues(alpha: 0.7),
              height: 1.4,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
