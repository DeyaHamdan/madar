import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/shadows.dart';
import '../../../features/history/providers/mission_history_provider.dart';

class BottomNavScaffold extends ConsumerWidget {
  final Widget child;

  const BottomNavScaffold({
    super.key,
    required this.child,
  });

  void _onItemTapped(int index, BuildContext context, WidgetRef ref) {
    if (index == 0) return; // Already on Home

    if (index == 1) {
      final hasActive = ref.read(missionHistoryProvider.notifier).hasActiveUserRequest;
      if (hasActive) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('You already have 2 active pending requests.'),
            backgroundColor: MadarColors.navy,
          ),
        );
        return;
      }
      context.push('/request');
      return;
    }
    if (index == 3) {
      context.push('/history');
      return;
    }
    if (index == 4) {
      context.push('/profile');
      return;
    }
    if (index == 2) {
      context.push('/tracking');
      return;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: child,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: MadarColors.surface,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          boxShadow: MadarShadows.navBar,
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: 0, // Always Home index
            onTap: (index) => _onItemTapped(index, context, ref),
            selectedItemColor: MadarColors.teal,
            unselectedItemColor: MadarColors.textDisabled,
            backgroundColor: MadarColors.surface,
            selectedFontSize: 12,
            unselectedFontSize: 12,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.add_circle_outline),
                activeIcon: Icon(Icons.add_circle),
                label: 'Request',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.location_on_outlined),
                activeIcon: Icon(Icons.location_on),
                label: 'Tracking',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.history_outlined),
                activeIcon: Icon(Icons.history),
                label: 'History',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
