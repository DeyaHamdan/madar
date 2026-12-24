import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/design_system/theme/colors.dart';
import '../providers/mission_wizard_provider.dart';

class Step2LocationScreen extends ConsumerStatefulWidget {
  const Step2LocationScreen({super.key});

  @override
  ConsumerState<Step2LocationScreen> createState() =>
      _Step2LocationScreenState();
}

class _Step2LocationScreenState extends ConsumerState<Step2LocationScreen> {
  final _ctrl = TextEditingController();

  @override
  void initState() {
    super.initState();

    final addr = ref.read(missionWizardProvider).locationAddress;
    if (addr != null) {
      _ctrl.text = addr;
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Where is the mission ?',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: MadarColors.navy,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Select the location for the drone mission.',
                  style: TextStyle(
                    fontSize: 14,
                    color: MadarColors.navy.withValues(alpha: 0.55),
                  ),
                ),
                const SizedBox(height: 16),

                // Search bar
                Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: MadarColors.border),
                  ),
                  child: TextField(
                    controller: _ctrl,
                    onChanged: (v) {
                      ref
                          .read(missionWizardProvider.notifier)
                          .updateLocation(address: v);
                      setState(() {});
                    },
                    style: const TextStyle(
                      fontSize: 14,
                      color: MadarColors.navy,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Search for a location...',
                      hintStyle: TextStyle(
                        fontSize: 14,
                        color: MadarColors.navy.withValues(alpha: 0.35),
                      ),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(13),
                        child: SvgPicture.asset(
                          'assets/images/maps/search_icon.svg',
                          width: 18,
                          height: 18,
                          colorFilter: ColorFilter.mode(
                            MadarColors.navy.withValues(alpha: 0.45),
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // Use Current Location
                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      _ctrl.text = 'Amman, Jordan';

                      ref.read(missionWizardProvider.notifier).updateLocation(
                            address: 'Amman, Jordan',
                            lat: 31.9539,
                            lng: 35.9106,
                          );

                      setState(() {});
                    },
                    icon: const Icon(
                      Icons.my_location,
                      size: 16,
                      color: MadarColors.teal,
                    ),
                    label: const Text(
                      'Use Current Location',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: MadarColors.teal,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: MadarColors.teal),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // Map
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          'assets/images/maps/Map.png',
                          fit: BoxFit.cover,
                        ),

                        // Zoom controls
                        Positioned(
                          right: 10,
                          bottom: 70,
                          child: Column(
                            children: [
                              _mapBtn(Icons.add),
                              const SizedBox(height: 4),
                              _mapBtn(Icons.remove),
                            ],
                          ),
                        ),

                        // Warning banner
                        Positioned(
                          left: 10,
                          right: 10,
                          bottom: 10,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF7ED),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: const Color(0xFFFFEDD5),
                              ),
                            ),
                            child: Row(
                              children: [
                                Image.asset(
                                  'assets/images/maps/Approval_Required.png',
                                  width: 22,
                                  height: 22,
                                ),
                                const SizedBox(width: 12),
                                const Expanded(
                                  child: Text(
                                    'Restricted Airspace - Approval Required',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFF9A3412),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Bottom button from the second code
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
          child: SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              onPressed: _ctrl.text.isNotEmpty
                  ? () {
                      ref.read(missionWizardProvider.notifier).updateLocation(
                            address: _ctrl.text,
                            lat: 31.9539,
                            lng: 35.9106,
                          );

                      ref.read(wizardStepProvider.notifier).setStep(2);
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: MadarColors.teal,
                disabledBackgroundColor:
                    MadarColors.teal.withValues(alpha: 0.5),
                foregroundColor: Colors.white,
                disabledForegroundColor: Colors.white.withValues(alpha: 0.7),
                shape: const StadiumBorder(),
                elevation: 0,
              ),
              child: const Text(
                'Continue',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _mapBtn(IconData icon) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 4,
          ),
        ],
      ),
      child: Icon(
        icon,
        size: 18,
        color: MadarColors.navy,
      ),
    );
  }
}