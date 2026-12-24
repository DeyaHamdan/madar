import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/design_system/theme/colors.dart';
import '../../core/design_system/theme/spacing.dart';
import '../history/providers/mission_history_provider.dart';
import 'widgets/hero_card.dart';
import 'widgets/active_mission_card.dart';
import 'widgets/stats_row.dart';
import 'widgets/live_tracking_preview.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Material(
      color: MadarColors.background,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: MadarSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: MadarSpacing.md),
              // App bar: Centered Logo + Right Notification
              _buildAppBar(context),
              const SizedBox(height: MadarSpacing.lg),
              // Hero card
              HeroCard(
                onRequestService: () {
                  final hasActive = ref.read(missionHistoryProvider.notifier).hasActiveUserRequest;
                  if (hasActive) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('You already have 2 active requests in progress.'),
                        backgroundColor: MadarColors.navy,
                      ),
                    );
                    return;
                  }
                  context.push('/request');
                },
              ),
              const SizedBox(height: MadarSpacing.lg),
              // Active Mission
              _sectionTitle('Active Mission'),
              const SizedBox(height: MadarSpacing.sm),
              ActiveMissionCard(
                onTrackLive: () => context.push('/tracking/mock-001'),
              ),
              const SizedBox(height: MadarSpacing.lg),
              // Stats
              _sectionTitle('Your Stats'),
              const SizedBox(height: MadarSpacing.sm),
              const StatsRow(),
              const SizedBox(height: MadarSpacing.lg),
              // Live Tracking Preview
              _sectionTitle('Live Tracking'),
              const SizedBox(height: MadarSpacing.sm),
              LiveTrackingPreview(
                onOpenFullMap: () => context.push('/tracking/mock-001'),
              ),
              const SizedBox(height: MadarSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Exactly centered logo (Figma size 120x44)
          Image.asset(
            'assets/images/logo_madar.png',
            width: 120,
            height: 44,
            fit: BoxFit.contain,
          ),
          // Right-aligned notification button
          Positioned(
            right: 0,
            child: GestureDetector(
              onTap: () => context.push('/notifications'),
              child: SvgPicture.asset(
                'assets/icons/notification_icon.svg',
                width: 44,
                height: 44,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(title, style: const TextStyle(
      fontSize: 18, fontWeight: FontWeight.bold, color: MadarColors.navy));
  }
}
