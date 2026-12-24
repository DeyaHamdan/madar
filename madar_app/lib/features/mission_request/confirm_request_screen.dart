import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../core/design_system/theme/colors.dart';
import 'providers/mission_wizard_provider.dart';
import '../history/providers/mission_history_provider.dart';
import '../../domain/models/mission_history_item.dart';
import '../../domain/models/mission_request.dart';

class ConfirmRequestScreen extends ConsumerWidget {
  const ConfirmRequestScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final req = ref.watch(missionWizardProvider);

    final serviceName = req.category.isNotEmpty ? req.category : 'Aerial Photography';
    
    final missionPurpose = req.missionPurpose?.isNotEmpty == true 
        ? req.missionPurpose! 
        : 'No mission purpose provided.';
    
    String extraDetails = '';
    if (req.estimatedAltitude != null) extraDetails += 'Altitude: ${req.estimatedAltitude}m';
    if (req.specialRequirements.isNotEmpty) {
      if (extraDetails.isNotEmpty) extraDetails += '\n';
      extraDetails += 'Reqs: ${req.specialRequirements.join(', ')}';
    }

    final locationStr = req.locationAddress?.isNotEmpty == true ? req.locationAddress! : 'Main St, Amman, Jordan';

    final scheduleStr = (req.selectedDateLabel != null && req.selectedTimeRange != null && req.selectedDuration != null)
        ? '${req.selectedDateLabel}  ${req.selectedTimeRange} (${req.selectedDuration})'
        : 'April 25, 2026  11:00AM - 12:00PM (1 Hour)';

    final providerName = req.selectedProvider?.name ?? 'Sky Vision';
    final providerLogo = req.selectedProvider?.logoUrl.isNotEmpty == true ? req.selectedProvider!.logoUrl : 'assets/images/Confirm_Request/Sky_Vision.png';
    final providerRating = req.selectedProvider?.rating ?? 4.0;
    final providerReviews = req.selectedProvider?.reviewsCount ?? 120;

    final droneName = req.selectedDroneName ?? 'DJI Matrice 300 RTK';
    final droneImg = req.selectedDroneImagePath ?? 'assets/images/Drone_Details/Drone.png';

    // Estimated Cost
    // Use provider estimated price if available, otherwise just use a fallback 55JD string.
    final costStr = req.selectedProvider?.estimatedPrice ?? '55JD';

    return Scaffold(
      backgroundColor: MadarColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── App Bar ──
            Container(
              color: MadarColors.surface,
              padding: const EdgeInsets.only(left: 4, right: 16, top: 8, bottom: 10),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: MadarColors.navy),
                    onPressed: () => context.pop(),
                  ),
                  const Expanded(
                    child: Text(
                      'Confirm Request',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: MadarColors.navy),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Container(height: 1, color: MadarColors.border),
            
            // ── Body ──
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                children: [
                  const Text('Review your mission details before submitting.', style: TextStyle(fontSize: 14, color: Colors.black54)),
                  const SizedBox(height: 16),
                  
                  // ── 1. Service & 2. Mission Purpose ──
                  _buildSectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildRowItem(
                          iconPath: req.serviceIconPath ?? 'assets/images/Confirm_Request/Service_icon.svg',
                          title: 'Service',
                          value: serviceName,
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Divider(height: 1, color: MadarColors.border),
                        ),
                        const Text('Mission Purpose', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: MadarColors.navy)),
                        const SizedBox(height: 4),
                        Text(missionPurpose, style: TextStyle(fontSize: 13, color: MadarColors.navy.withValues(alpha: 0.6))),
                        if (extraDetails.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text(extraDetails, style: TextStyle(fontSize: 12, color: MadarColors.navy.withValues(alpha: 0.5))),
                        ]
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  // ── 3. Location ──
                  _buildSectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildIcon('assets/images/Confirm_Request/Location_icon.svg'),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Location', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: MadarColors.navy)),
                                  const SizedBox(height: 2),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(locationStr, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 13, color: MadarColors.navy.withValues(alpha: 0.6))),
                                      ),
                                      const SizedBox(width: 8),
                                      const Text('View Map', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: MadarColors.teal, decoration: TextDecoration.underline, decorationColor: MadarColors.teal)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            'assets/images/Confirm_Request/map.png',
                            width: double.infinity,
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  // ── 4. Schedule ──
                  _buildSectionCard(
                    child: _buildRowItem(
                      iconPath: 'assets/images/Confirm_Request/Schedule_icon.svg',
                      title: 'Schedule',
                      value: scheduleStr,
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  // ── 5. Provider / Drone ──
                  _buildSectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: MadarColors.teal.withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: providerLogo.endsWith('.svg') 
                                    ? SvgPicture.asset(providerLogo, fit: BoxFit.contain, width: 24, height: 24)
                                    : Image.asset(providerLogo, fit: BoxFit.cover),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(providerName, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: MadarColors.navy)),
                                      ),
                                      const SizedBox(width: 8),
                                      const Text('Change', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: MadarColors.teal, decoration: TextDecoration.underline, decorationColor: MadarColors.teal)),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      ...List.generate(5, (i) => Icon(i < providerRating.floor() ? Icons.star : (i < providerRating ? Icons.star_half : Icons.star_border), color: const Color(0xFFFFC107), size: 12)),
                                      const SizedBox(width: 4),
                                      Text('$providerRating / $providerReviews reviews', style: TextStyle(fontSize: 11, color: MadarColors.navy.withValues(alpha: 0.5))),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: Text(droneName, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: MadarColors.navy)),
                            ),
                            Image.asset(droneImg, width: 100, height: 60, fit: BoxFit.contain),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  // ── 6. Estimated Cost ──
                  _buildSectionCard(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(color: MadarColors.teal.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(20)),
                          child: const Icon(Icons.flight, color: MadarColors.teal, size: 20),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text('Estimated Cost', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: MadarColors.navy)),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(costStr, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: MadarColors.navy)),
                            const SizedBox(height: 2),
                            Text('5JD service fee included', style: TextStyle(fontSize: 10, color: MadarColors.navy.withValues(alpha: 0.4))),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
            
            // ── Bottom button ──
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    // Generate a new unique display ID (e.g. #10426 based on timestamp or just incremental)
                    // For now let's use a random-ish but sequential-looking number based on current list length
                    final missions = ref.read(missionHistoryProvider);
                    final nextIdNumber = 10425 + missions.where((m) => m.isUserCreated).length + 1;
                    final generatedId = '#$nextIdNumber';
                    
                    // Update display ID in wizard for Track Request screen to use
                    ref.read(missionWizardProvider.notifier).updateDisplayId(generatedId);

                    // Create History Item from Wizard State
                    final historyItem = MissionHistoryItem(
                      id: generatedId,
                      title: req.category.isNotEmpty ? req.category : 'Aerial Photography',
                      providerName: req.selectedProvider?.name ?? 'Sky Vision',
                      location: req.locationAddress?.isNotEmpty == true ? req.locationAddress! : 'Main St, Amman, Jordan',
                      date: req.selectedDateLabel ?? 'April 25, 2026',
                      time: req.selectedTimeRange ?? '11:00AM - 12:00PM',
                      status: MissionState.pending,
                      isUserCreated: true,
                      imageUrl: 'assets/images/mission_status/location_map_preview.png',
                      droneIconPath: req.selectedDroneImagePath,
                      droneName: req.selectedDroneName ?? 'DJI Matrice 300 RTK',
                      missionPurpose: req.missionPurpose,
                    );
                    
                    // Save to history
                    ref.read(missionHistoryProvider.notifier).addOrUpdateMission(historyItem);
                    
                    context.push('/request/submitted');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MadarColors.teal,
                    foregroundColor: Colors.white,
                    shape: const StadiumBorder(),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Submit Request',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: MadarColors.border),
        boxShadow: [
          BoxShadow(color: MadarColors.navy.withValues(alpha: 0.03), blurRadius: 6, offset: const Offset(0, 2)),
        ],
      ),
      child: child,
    );
  }

  Widget _buildIcon(String path) {
    return Container(
      width: 40,
      height: 40,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: MadarColors.teal.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20),
      ),
      child: path.endsWith('.svg') 
          ? SvgPicture.asset(path, fit: BoxFit.contain)
          : Image.asset(path, fit: BoxFit.contain),
    );
  }

  Widget _buildRowItem({required String iconPath, required String title, required String value}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildIcon(iconPath),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: MadarColors.navy)),
              const SizedBox(height: 4),
              Text(value, style: TextStyle(fontSize: 13, color: MadarColors.navy.withValues(alpha: 0.6))),
            ],
          ),
        ),
      ],
    );
  }
}
