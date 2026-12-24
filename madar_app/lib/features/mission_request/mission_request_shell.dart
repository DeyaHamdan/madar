import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../core/design_system/theme/colors.dart';
import 'providers/mission_wizard_provider.dart';
import 'steps/step1_category_screen.dart';
import 'steps/step2_location_screen.dart';
import 'steps/step3_schedule_screen.dart';
import 'steps/step4_details_screen.dart';
import 'steps/step5_provider_screen.dart';

class MissionRequestShell extends ConsumerWidget {
  const MissionRequestShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final step = ref.watch(wizardStepProvider);

    return Scaffold(
      backgroundColor: MadarColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Custom App Bar ──
            Container(
              color: MadarColors.surface,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      if (step > 0) {
                        ref.read(wizardStepProvider.notifier).setStep(step - 1);
                      } else {
                        context.pop();
                      }
                    },
                    child: const Icon(Icons.arrow_back_ios_new, size: 18, color: MadarColors.navy),
                  ),
                  const Expanded(
                    child: Text(
                      'Request Drone Service',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: MadarColors.navy),
                    ),
                  ),
                  SvgPicture.asset(
                    'assets/images/step${step + 1}.svg',
                    height: 24,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
            ),
            // ── Divider ──
            Container(height: 1, color: MadarColors.border),
            // ── Step Body ──
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: KeyedSubtree(
                  key: ValueKey(step),
                  child: _body(step),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _body(int step) {
    switch (step) {
      case 0: return const Step1CategoryScreen();
      case 1: return const Step2LocationScreen();
      case 2: return const Step3ScheduleScreen();
      case 3: return const Step4DetailsScreen();
      case 4: return const Step5ProviderScreen();
      default: return const SizedBox.shrink();
    }
  }
}
