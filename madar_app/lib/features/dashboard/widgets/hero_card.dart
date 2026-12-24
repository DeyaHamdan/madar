import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/design_system/theme/colors.dart';

/// Hero card: "Need a Drone Service?" with exported SVG background.
class HeroCard extends StatelessWidget {
  final VoidCallback onRequestService;

  const HeroCard({super.key, required this.onRequestService});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 136,
      decoration: BoxDecoration(
        color: MadarColors.teal,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: MadarColors.teal.withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background SVG ellipses
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SvgPicture.asset(
                'assets/images/Hero_card_background.svg',
                fit: BoxFit.cover,
                // Do not tint the SVG so it keeps its original design exported from Figma
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.only(
              left: 20, top: 20, right: 20, bottom: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Need a Drone Service?',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Request a licensed flight now.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
                const Spacer(),
                SizedBox(
                  height: 36,
                  width: 177,
                  child: ElevatedButton(
                    onPressed: onRequestService,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: MadarColors.navy,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    child: const Text('Request Service'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
