import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/design_system/theme/colors.dart';
import 'providers/mission_wizard_provider.dart';

class RequestSubmittedScreen extends ConsumerWidget {
  const RequestSubmittedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final displayId = ref.watch(missionWizardProvider).displayId ?? '#10426';

    return Scaffold(
      backgroundColor: MadarColors.background,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ── Green Check Icon ──
              Container(
                width: 90,
                height: 90,
                decoration: const BoxDecoration(
                  color: Color(0xFF2DCA73), // Bright green matching Figma
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_rounded, color: Colors.white, size: 60),
              ),
              const SizedBox(height: 24),
              
              // ── Main Title ──
              const Text(
                'Request Submitted\nSuccessfully!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: MadarColors.navy, height: 1.3),
              ),
              const SizedBox(height: 32),
              
              // ── Request Details Card ──
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: MadarColors.border),
                  boxShadow: [
                    BoxShadow(color: MadarColors.navy.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4)),
                  ],
                ),
                child: Column(
                  children: [
                    Text('Request ID: $displayId', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: MadarColors.navy)),
                    const SizedBox(height: 6),
                    RichText(
                      text: TextSpan(
                        text: 'Status: ',
                        style: TextStyle(fontSize: 14, color: MadarColors.navy.withValues(alpha: 0.5)),
                        children: [
                          TextSpan(
                            text: 'Pending Review',
                            style: TextStyle(fontWeight: FontWeight.w600, color: MadarColors.navy.withValues(alpha: 0.7)),
                          ),
                        ],
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Divider(height: 1, color: MadarColors.border),
                    ),
                    Text(
                      'You will be notified within 1-2 hours',
                      style: TextStyle(fontSize: 14, color: MadarColors.navy.withValues(alpha: 0.6)),
                    ),
                    const SizedBox(height: 24),
                    
                    // ── Track Request Button ──
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          final id = displayId.replaceAll('#', '');
                          context.push('/history/status/$id');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: MadarColors.teal,
                          foregroundColor: Colors.white,
                          shape: const StadiumBorder(),
                          elevation: 0,
                        ),
                        child: const Text('Track Request', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
