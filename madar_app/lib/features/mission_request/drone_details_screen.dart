import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../core/design_system/theme/colors.dart';
import 'providers/mission_wizard_provider.dart';

class DroneDetailsScreen extends ConsumerWidget {
  const DroneDetailsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
                      'Drone Details',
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
                  _droneCard(),
                  const SizedBox(height: 16),
                  _specGrid(),
                  const SizedBox(height: 16),
                  _trustCard(),
                  const SizedBox(height: 20),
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
                    ref.read(missionWizardProvider.notifier).updateDrone(
                      droneName: 'DJI Matrice 300 RTK',
                      imagePath: 'assets/images/Drone_Details/Drone.png',
                      costPerHour: '50JD per hour',
                    );
                    context.push('/request/confirm');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MadarColors.teal,
                    foregroundColor: Colors.white,
                    shape: const StadiumBorder(),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Select Drone',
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

  /// Large drone card with image + title + description
  Widget _droneCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: MadarColors.navy.withValues(alpha: 0.06), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: [
          // Drone image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
            child: Image.asset(
              'assets/images/Drone_Details/Drone.png',
              width: double.infinity,
              height: 180,
              fit: BoxFit.cover,
            ),
          ),
          // Title + subtitle
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'DJI Matrice 300 RTK',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: MadarColors.navy),
                ),
                const SizedBox(height: 6),
                Text(
                  'Advanced enterprise drone capable of various missions including surveying, inspection, and emergency response.',
                  style: TextStyle(fontSize: 13, color: MadarColors.navy.withValues(alpha: 0.6), height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 2x2 spec grid
  Widget _specGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 4,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        mainAxisExtent: 120, // Increased to prevent vertical overflow
      ),
      itemBuilder: (context, index) {
        if (index == 0) return const _SpecCard(svgPath: 'assets/images/Drone_Details/Camera_Type.svg', title: 'Camera Type', value: '38MP Full-Frame', subtitle: 'High-resolution photography');
        if (index == 1) return const _SpecCard(svgPath: 'assets/images/Drone_Details/Flight_Time.svg', title: 'Flight Time', value: 'Up to 55 min', subtitle: 'Extended operational range');
        if (index == 2) return const _SpecCard(svgPath: 'assets/images/Drone_Details/Payload_Capacity.svg', title: 'Payload Capacity', value: 'Up to 2.7 Kg', subtitle: 'Supports multi-sensor setups');
        return const _SpecCard(svgPath: 'assets/images/Drone_Details/Cost_Per_Hour.svg', title: 'Cost Per Hour', value: '50JD per hour', subtitle: 'Estimated operational cost');
      },
    );
  }

  /// Trust/pilot card
  Widget _trustCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: MadarColors.navy.withValues(alpha: 0.04), blurRadius: 6, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              'assets/images/Drone_Details/poilet.png',
              width: 64,
              height: 64,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _trustRow('Licensed & insured pilot'),
                const SizedBox(height: 8),
                _trustRow('Fully equipped service vehicle'),
                const SizedBox(height: 8),
                _trustRow('complies with all regulations'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _trustRow(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.check_circle, color: MadarColors.teal, size: 18),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 13, color: MadarColors.navy.withValues(alpha: 0.8), height: 1.3),
          ),
        ),
      ],
    );
  }
}

/// Individual spec card in the 2x2 grid
class _SpecCard extends StatelessWidget {
  final String svgPath;
  final String title;
  final String value;
  final String subtitle;

  const _SpecCard({
    required this.svgPath,
    required this.title,
    required this.value,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: MadarColors.border),
        boxShadow: [
          BoxShadow(color: MadarColors.navy.withValues(alpha: 0.03), blurRadius: 4, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: MadarColors.teal.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SvgPicture.asset(svgPath, fit: BoxFit.contain),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13, color: MadarColors.navy, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Text(value, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 10, color: MadarColors.navy.withValues(alpha: 0.5))),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Text(subtitle, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 10, color: MadarColors.navy.withValues(alpha: 0.4))),
          ),
        ],
      ),
    );
  }
}
