import 'package:flutter/material.dart';
import '../../../core/design_system/theme/colors.dart';
import '../../../core/design_system/theme/spacing.dart';

/// Live tracking preview card with a map-style placeholder (image).
class LiveTrackingPreview extends StatelessWidget {
  final VoidCallback onOpenFullMap;

  const LiveTrackingPreview({super.key, required this.onOpenFullMap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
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
          // Map placeholder area
          Container(
            height: 160,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFFE8F0FE),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  child: Image.asset(
                    'assets/images/Live_Tracking_background.png',
                    width: double.infinity,
                    height: 160,
                    fit: BoxFit.cover,
                  ),
                ),
                // Label
                Positioned(
                  top: 12, left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('Live Preview',
                      style: TextStyle(fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: MadarColors.navy)),
                  ),
                ),
              ],
            ),
          ),
          // Bottom section
          Padding(
            padding: const EdgeInsets.all(MadarSpacing.md),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Live Tracking',
                      style: TextStyle(fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: MadarColors.navy)),
                    SizedBox(height: 4),
                    Text('Amman Downtown Mission',
                      style: TextStyle(fontSize: 13,
                        color: MadarColors.textSecondary)),
                  ],
                ),
                SizedBox(
                  height: 40,
                  child: ElevatedButton(
                    onPressed: onOpenFullMap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: MadarColors.teal,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                      textStyle: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                    child: const Text('Open Full Map'),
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
