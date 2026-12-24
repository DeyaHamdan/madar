import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/design_system/theme/colors.dart';
import '../providers/mission_wizard_provider.dart';

class Step1CategoryScreen extends ConsumerWidget {
  const Step1CategoryScreen({super.key});

  static const _categories = [
    _Cat('Aerial Photography', 'Capture photos and videos.', 'assets/images/request/Aerial_Photography_icon.png'),
    _Cat('Agriculture Scan / Spraying', 'Crop analysis and field spraying.', 'assets/images/request/Agriculture_Scan_icon.png'),
    _Cat('Site Inspection', 'Building and equipment inspection.', 'assets/images/request/Site_Inspection_icon.png'),
    _Cat('Real Estate', 'Property marketing visuals.', 'assets/images/request/Real_Estate_icon.png'),
    _Cat('Survey & Mapping', 'Land and topographic surveys.', 'assets/images/request/Survey_Mapping_icon.png'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(missionWizardProvider).category;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 24, 20, 16),
          child: Text(
            'What do you need ?',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: MadarColors.navy),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: _categories.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final cat = _categories[index];
              final isSelected = selected == cat.name;
              return _buildCard(ref, cat, isSelected);
            },
          ),
        ),
        // ── Bottom button ──
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              onPressed: selected.isNotEmpty
                  ? () => ref.read(wizardStepProvider.notifier).setStep(1)
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: MadarColors.teal,
                disabledBackgroundColor: MadarColors.teal.withValues(alpha: 0.5),
                foregroundColor: Colors.white,
                disabledForegroundColor: Colors.white.withValues(alpha: 0.7),
                shape: const StadiumBorder(), // Pill shape
                elevation: 0,
              ),
              child: const Text('Continue', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCard(WidgetRef ref, _Cat cat, bool isSelected) {
    return GestureDetector(
      onTap: () => ref.read(missionWizardProvider.notifier).updateCategory(
        category: cat.name,
        description: cat.desc,
        iconPath: cat.icon,
      ),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white, // White card
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? MadarColors.teal : Colors.transparent,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Image.asset(cat.icon, width: 52, height: 52, fit: BoxFit.contain),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cat.name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: MadarColors.navy,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    cat.desc,
                    style: TextStyle(
                      fontSize: 13,
                      color: MadarColors.navy.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Cat {
  final String name;
  final String desc;
  final String icon;
  const _Cat(this.name, this.desc, this.icon);
}
