import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/design_system/theme/colors.dart';
import '../../domain/models/mission_history_item.dart';
import '../../domain/models/mission_request.dart';
import 'widgets/mission_status_header.dart';
import 'widgets/mission_detail_tile.dart';
import 'providers/mission_history_provider.dart';

class MissionStatusScreen extends ConsumerWidget {
  final String missionId;

  const MissionStatusScreen({super.key, required this.missionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final missions = ref.watch(missionHistoryProvider);
    final mission = missions.firstWhere(
      (m) => m.id.replaceAll('#', '') == missionId,
      orElse: () => missions.first,
    );

    return Scaffold(
      backgroundColor: MadarColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: MadarColors.navy),
          onPressed: () => context.go('/history'),
        ),
        title: const Text(
          'Mission Status',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: MadarColors.navy,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      MissionStatusHeader(status: mission.status),
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Request ID Box
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE0F7F7),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: const Color(0xFFB2EBF2)),
                              ),
                              child: Text(
                                'Request ID: ${mission.id}',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: MadarColors.teal,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            
                            // Rejected Variant Warning
                            if (mission.status == MissionState.rejected) ...[
                              _buildRejectedReason(),
                              const SizedBox(height: 20),
                            ],

                            // Mission Details
                            MissionDetailTile(
                              iconPath: 'assets/icons/mission_status/service_icon.svg',
                              title: 'Service',
                              value: mission.title,
                            ),
                            MissionDetailTile(
                              iconPath: 'assets/icons/mission_status/service_icon.svg',
                              title: 'Mission Purpose',
                              value: mission.missionPurpose ?? 'Conduct aerial survey of the site for construction planning',
                            ),
                            MissionDetailTile(
                              iconPath: 'assets/icons/mission_status/location_icon.svg',
                              title: 'Location',
                              value: mission.location,
                              trailing: GestureDetector(
                                onTap: () {},
                                child: const Text(
                                  'View Map',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: MadarColors.teal,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.asset(
                                  'assets/images/mission_status/location_map_preview.png',
                                  width: double.infinity,
                                  height: 80,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            MissionDetailTile(
                              iconPath: 'assets/icons/mission_status/schedule_icon.svg',
                              title: 'Schedule',
                              value: '${mission.date}  ${mission.time}',
                            ),
                            
                            // Provider & Drone section
                            _buildProviderInfo(mission),
                            
                            // Completed Variant Deliverables
                            if (mission.status == MissionState.completed) ...[
                              const SizedBox(height: 20),
                              _buildCompletedDeliverables(),
                              const SizedBox(height: 20),
                              _buildExperienceRating(context),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildActionButton(context, mission.status),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProviderInfo(MissionHistoryItem mission) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF3F4F6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFE0F2F1),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Image.asset(
                  'assets/icons/mission_status/provider_drone_icon.png',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      mission.status == MissionState.completed ? '${mission.providerName}\nTarek Hussein' : mission.providerName,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: MadarColors.navy,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        ...List.generate(5, (i) => Icon(
                          i < 4 ? Icons.star : Icons.star_border,
                          color: const Color(0xFFFFC107),
                          size: 14,
                        )),
                        const SizedBox(width: 6),
                        const Text(
                          '4.0 / 120 reviews',
                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF9CA3AF),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Text(
                  mission.droneName ?? 'DJI Matrice 300 RTK',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: MadarColors.navy,
                  ),
                ),
              ),
              Image.asset(
                'assets/images/mission_status/drone_matrice_300.png',
                width: 120,
                height: 60,
                fit: BoxFit.contain,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRejectedReason() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1F2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFECDD3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.warning_amber_rounded, color: Color(0xFFE11D48), size: 36),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mission Rejected',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: MadarColors.navy,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Reason: No-fly zone restriction in the area.',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompletedDeliverables() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(
                'assets/images/mission_status/completed_video_preview.png',
                width: double.infinity,
                height: 160,
                fit: BoxFit.cover,
              ),
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.4),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 32),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildExperienceRating(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF3F4F6)),
      ),
      child: Column(
        children: [
          const Text(
            'How was your experience?',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: MadarColors.navy,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (i) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Icon(
                i < 4 ? Icons.star : Icons.star_border,
                color: const Color(0xFFFFC107),
                size: 36,
              ),
            )),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE5E7EB)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const TextField(
              maxLines: 2,
              decoration: InputDecoration(
                hintText: 'Write about your experience...',
                hintStyle: TextStyle(fontSize: 13, color: Color(0xFF9CA3AF)),
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Feedback submitted. Thank you!')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: MadarColors.teal,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                elevation: 0,
              ),
              child: const Text('Submit', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, MissionState status) {
    if (status == MissionState.pending) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SizedBox(
          width: double.infinity,
          height: 50,
          child: OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Contacting provider...')),
              );
            },
            icon: SvgPicture.asset(
              'assets/icons/mission_status/Contact_icon.svg',
              width: 20,
              height: 20,
              colorFilter: const ColorFilter.mode(Color(0xFFE11D48), BlendMode.srcIn),
            ),
            label: const Text('Contact Provider', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFE11D48),
              side: const BorderSide(color: Color(0xFFE11D48)),
              shape: const StadiumBorder(),
            ),
          ),
        ),
      );
    }
    
    if (status == MissionState.approved) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SizedBox(
          width: double.infinity,
          height: 50,
          child: OutlinedButton.icon(
            onPressed: () => context.push('/payment'),
            icon: SvgPicture.asset(
              'assets/icons/mission_status/payment_card_icon.svg',
              width: 20,
              height: 20,
              colorFilter: const ColorFilter.mode(MadarColors.teal, BlendMode.srcIn),
            ),
            label: const Text('Proceed to Payment', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            style: OutlinedButton.styleFrom(
              foregroundColor: MadarColors.teal,
              side: const BorderSide(color: MadarColors.teal),
              shape: const StadiumBorder(),
            ),
          ),
        ),
      );
    }

    return const SizedBox.shrink();
  }
}
