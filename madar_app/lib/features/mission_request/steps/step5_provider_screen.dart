import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../domain/models/provider.dart' as models;
import '../../../core/design_system/theme/colors.dart';
import '../providers/mission_wizard_provider.dart';

class Step5ProviderScreen extends ConsumerWidget {
  const Step5ProviderScreen({super.key});

  static const _data = [
    _PD('p1', 'Sky Vision', 4.0, 120, 195, 'Tomorrow 11:30 AM', '70JD - 100JD', 'assets/images/Confirm_Request/Sky_Vision.png'),
    _PD('p2', 'AeroDrone', 4.0, 89, 128, 'Tomorrow 1:00 PM', '50JD - 85JD', 'assets/images/request/Aerial_Photography_icon.png'),
    _PD('p3', 'Vertex Aerospace', 4.8, 154, 207, 'Tomorrow 3:00 PM', '50JD - 85JD', 'assets/images/request/Aerial_Photography_icon.png'),
    _PD('p4', 'DroneTech', 4.0, 73, 89, 'Tomorrow 3:00 PM', '80JD - 90JD', 'assets/images/request/Aerial_Photography_icon.png'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sel = ref.watch(missionWizardProvider).selectedProvider;

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            children: [
              const Text('Choose a provider',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: MadarColors.navy)),
              const SizedBox(height: 6),
              Text('Select a drone service company for your mission.',
                style: TextStyle(fontSize: 14, color: MadarColors.navy.withValues(alpha: 0.55))),
              const SizedBox(height: 24),
              ..._data.asMap().entries.map((e) {
                final p = e.value;
                final isFirst = e.key == 0;
                final isSelected = sel?.id == p.id;
                
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _ProviderCard(
                    data: p,
                    isSelected: isSelected,
                    isRecommended: isFirst,
                    onSelect: () => _saveProvider(ref, p),
                    onViewDetails: () {
                      _saveProvider(ref, p);
                      context.push('/request/drone-details');
                    },
                  ),
                );
              }),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }

  void _saveProvider(WidgetRef ref, _PD p) {
    ref.read(missionWizardProvider.notifier).updateProvider(
      models.Provider(
        id: p.id,
        name: p.name,
        description: '',
        logoUrl: p.logo,
        rating: p.rating,
        reviewsCount: p.reviews,
        basePricePerHour: 100, // Using mock base price since string ranges are shown
        nextAvailable: p.nextAvailable,
        estimatedPrice: p.estimatedPrice,
      ),
    );
  }
}

class _PD {
  final String id, name, logo, nextAvailable, estimatedPrice;
  final double rating;
  final int reviews, completedMissions;
  const _PD(this.id, this.name, this.rating, this.reviews, this.completedMissions, this.nextAvailable, this.estimatedPrice, this.logo);
}

class _ProviderCard extends StatelessWidget {
  final _PD data;
  final bool isSelected, isRecommended;
  final VoidCallback onSelect, onViewDetails;

  const _ProviderCard({
    required this.data,
    required this.isSelected,
    required this.isRecommended,
    required this.onSelect,
    required this.onViewDetails,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSelect,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected ? MadarColors.teal.withValues(alpha: 0.03) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? MadarColors.teal : MadarColors.border,
            width: isSelected ? 1.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: MadarColors.navy.withValues(alpha: 0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            // ── Top Section ──
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _logo(),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(data.name,
                                style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: MadarColors.navy)),
                          ),
                          if (isRecommended) _badge(),
                        ],
                      ),
                      const SizedBox(height: 2),
                      _stars(),
                      const SizedBox(height: 2),
                      Text('${data.completedMissions} mission completed',
                          style: TextStyle(fontSize: 12, color: MadarColors.navy.withValues(alpha: 0.5))),
                    ],
                  ),
                ),
              ],
            ),
            
            // ── Divider ──
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Container(height: 1, color: MadarColors.border),
            ),
            
            // ── Bottom Section ──
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _infoRow(Icons.access_time_rounded, 'Next available: ${data.nextAvailable}'),
                      const SizedBox(height: 4),
                      _infoRow(Icons.attach_money_rounded, 'Estimated: ${data.estimatedPrice}'),
                    ],
                  ),
                ),
                SizedBox(
                  height: 32,
                  child: OutlinedButton(
                    onPressed: onViewDetails,
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: MadarColors.teal),
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      foregroundColor: MadarColors.teal,
                    ),
                    child: const Text('View Details', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _logo() {
    if (data.logo.isNotEmpty) {
      return Image.asset(data.logo, width: 56, height: 56, fit: BoxFit.contain);
    }
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(color: MadarColors.background, borderRadius: BorderRadius.circular(10)),
      child: Icon(Icons.flight, color: isSelected ? MadarColors.teal : MadarColors.navy, size: 26),
    );
  }

  Widget _badge() => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF7E6), // Light yellow background
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Text('Recommended',
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Color(0xFFF5A623))),
      );

  Widget _stars() {
    return Row(
      children: [
        ...List.generate(
          5,
          (i) => Icon(
            i < data.rating.floor()
                ? Icons.star
                : (i < data.rating ? Icons.star_half : Icons.star_border),
            color: const Color(0xFFFFC107),
            size: 14,
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text('${data.rating} / ${data.reviews} reviews',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: MadarColors.navy.withValues(alpha: 0.5))),
        ),
      ],
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: MadarColors.navy.withValues(alpha: 0.5)),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: MadarColors.navy.withValues(alpha: 0.7))),
        ),
      ],
    );
  }
}
