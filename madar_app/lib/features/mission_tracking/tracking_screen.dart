import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../core/design_system/theme/colors.dart';
import '../history/widgets/mission_detail_tile.dart';

class TrackingScreen extends StatelessWidget {
  final String missionId;

  const TrackingScreen({super.key, required this.missionId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MadarColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: MadarColors.navy),
          onPressed: () => context.go('/home'),
        ),
        title: const Text(
          'Drone In Progress',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: MadarColors.navy,
          ),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: MadarColors.border, height: 1),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                // Map Card
                _buildMapCard(),
                const SizedBox(height: 20),
                
                // Telemetry Row
                _buildTelemetryRow(),
                const SizedBox(height: 20),
                
                // Live Preview
                _buildLivePreview(),
                const SizedBox(height: 24),
                
                // Mission Details
                const Text(
                  'Mission Details',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: MadarColors.navy,
                  ),
                ),
                const SizedBox(height: 16),
                
                const MissionDetailTile(
                  iconPath: 'assets/icons/mission_status/service_icon.svg',
                  title: 'Service',
                  value: 'Aerial Photography',
                ),
                const MissionDetailTile(
                  iconPath: 'assets/icons/mission_status/service_icon.svg',
                  title: 'Mission Purpose',
                  value: 'Conduct aerial survey of the site for construction planning',
                ),
                MissionDetailTile(
                  iconPath: 'assets/icons/mission_status/location_icon.svg',
                  title: 'Location',
                  value: 'Main St, Amman, Jordan',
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
                const MissionDetailTile(
                  iconPath: 'assets/icons/mission_status/schedule_icon.svg',
                  title: 'Schedule',
                  value: 'April 25, 2026  11:00AM - 12:00PM (1 Hour)',
                ),
                
                // Provider Section
                _buildProviderInfo(),
                const SizedBox(height: 20),
              ],
            ),
          ),
          
          // Bottom Buttons
          _buildBottomButtons(context),
        ],
      ),
    );
  }

  Widget _buildMapCard() {
    return Container(
      height: 240,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              'assets/images/tracking/tracking_map.png',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          // Time remaining pill
          Positioned(
            top: 16,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: MadarColors.teal,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Estimated flight time remaining: 21 min',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          // View Map button
          Positioned(
            bottom: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: MadarColors.teal,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.map_outlined, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTelemetryRow() {
    return Row(
      children: [
        _buildStatItem('Battery Level', '59%', 'assets/icons/tracking/battery_icon.svg', const Color(0xFF10B981)),
        const SizedBox(width: 12),
        _buildStatItem('Altitude', '82m', 'assets/icons/tracking/altitude_icon.svg', MadarColors.teal),
        const SizedBox(width: 12),
        _buildStatItem('Flight Time', '21:55', 'assets/icons/tracking/flight_time_icon.svg', MadarColors.navy),
      ],
    );
  }

  Widget _buildStatItem(String label, String value, String iconPath, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: MadarColors.border),
        ),
        child: Column(
          children: [
            SvgPicture.asset(
              iconPath,
              width: 20,
              height: 20,
              colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                fontSize: 10,
                color: Color(0xFF6B7280),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLivePreview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Live Preview',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: MadarColors.navy,
          ),
        ),
        const SizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(
                'assets/images/tracking/live_preview.png',
                width: double.infinity,
                height: 180,
                fit: BoxFit.cover,
              ),
              // REC indicator
              Positioned(
                top: 12,
                left: 12,
                child: Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      'LIVE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProviderInfo() {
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
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sky Vision\nTarek Hussein',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: MadarColors.navy,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.star, color: Color(0xFFFFC107), size: 14),
                        Icon(Icons.star, color: Color(0xFFFFC107), size: 14),
                        Icon(Icons.star, color: Color(0xFFFFC107), size: 14),
                        Icon(Icons.star, color: Color(0xFFFFC107), size: 14),
                        Icon(Icons.star_border, color: Color(0xFFFFC107), size: 14),
                        SizedBox(width: 6),
                        Text(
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
              const Expanded(
                child: Text(
                  'DJI Matrice 300 RTK',
                  style: TextStyle(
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

  Widget _buildBottomButtons(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 16 + MediaQuery.of(context).padding.bottom),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 48,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Contacting Pilot...')),
                  );
                },
                icon: const Icon(Icons.person_outline, size: 20),
                label: const Text('Contact Pilot'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: MadarColors.teal,
                  foregroundColor: Colors.white,
                  shape: const StadiumBorder(),
                  elevation: 0,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: SizedBox(
              height: 48,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Contacting Provider...')),
                  );
                },
                icon: const Icon(Icons.business_outlined, size: 20),
                label: const Text('Contact Provider'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: MadarColors.teal,
                  foregroundColor: Colors.white,
                  shape: const StadiumBorder(),
                  elevation: 0,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
