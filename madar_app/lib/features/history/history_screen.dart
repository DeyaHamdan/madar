import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/design_system/theme/colors.dart';
import '../../domain/models/mission_request.dart';
import 'widgets/history_filter_chip.dart';
import 'widgets/history_mission_card.dart';
import 'providers/mission_history_provider.dart';

class HistoryFilterNotifier extends Notifier<String> {
  @override
  String build() => 'All';

  void setFilter(String filter) {
    state = filter;
  }
}

final historyFilterProvider = NotifierProvider<HistoryFilterNotifier, String>(HistoryFilterNotifier.new);

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedFilter = ref.watch(historyFilterProvider);

    final missions = ref.watch(missionHistoryProvider);
    final filteredMissions = missions.where((m) {
      if (selectedFilter == 'All') return true;
      if (selectedFilter == 'Pending') return m.status == MissionState.pending;
      if (selectedFilter == 'Approved') return m.status == MissionState.approved;
      if (selectedFilter == 'In Progress') return m.status == MissionState.active;
      if (selectedFilter == 'Completed') return m.status == MissionState.completed;
      if (selectedFilter == 'Rejected') return m.status == MissionState.rejected;
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: MadarColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: MadarColors.navy),
          onPressed: () => context.go('/home'),
        ),
        title: const Text(
          'History',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: MadarColors.navy,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: MadarColors.navy),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Search functionality coming soon')),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(height: 1, color: MadarColors.border),
          const SizedBox(height: 16),
          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                HistoryFilterChip(
                  label: 'All',
                  isSelected: selectedFilter == 'All',
                  dotColor: Colors.transparent,
                  onTap: () => ref.read(historyFilterProvider.notifier).setFilter('All'),
                ),
                const SizedBox(width: 8),
                HistoryFilterChip(
                  label: 'Pending',
                  isSelected: selectedFilter == 'Pending',
                  dotColor: const Color(0xFFFFC107),
                  onTap: () => ref.read(historyFilterProvider.notifier).setFilter('Pending'),
                ),
                const SizedBox(width: 8),
                HistoryFilterChip(
                  label: 'Approved',
                  isSelected: selectedFilter == 'Approved',
                  dotColor: Colors.green,
                  onTap: () => ref.read(historyFilterProvider.notifier).setFilter('Approved'),
                ),
                const SizedBox(width: 8),
                HistoryFilterChip(
                  label: 'In Progress',
                  isSelected: selectedFilter == 'In Progress',
                  dotColor: Colors.purple,
                  onTap: () => ref.read(historyFilterProvider.notifier).setFilter('In Progress'),
                ),
                const SizedBox(width: 8),
                HistoryFilterChip(
                  label: 'Completed',
                  isSelected: selectedFilter == 'Completed',
                  dotColor: Colors.grey,
                  onTap: () => ref.read(historyFilterProvider.notifier).setFilter('Completed'),
                ),
                const SizedBox(width: 8),
                HistoryFilterChip(
                  label: 'Rejected',
                  isSelected: selectedFilter == 'Rejected',
                  dotColor: Colors.red,
                  onTap: () => ref.read(historyFilterProvider.notifier).setFilter('Rejected'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Missions List
          Expanded(
            child: filteredMissions.isEmpty
                ? _buildEmptyState(context)
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                    itemCount: filteredMissions.length,
                    itemBuilder: (context, index) {
                      final mission = filteredMissions[index];
                      return HistoryMissionCard(
                        mission: mission,
                        onTap: () {
                          final id = mission.id.replaceAll('#', '');
                          if (mission.status == MissionState.active) {
                            context.push('/tracking/$id');
                          } else {
                            context.push('/history/status/$id');
                          }
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: MadarColors.teal.withValues(alpha: 0.05),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.assignment_outlined,
                size: 48,
                color: MadarColors.teal,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'No requests yet',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: MadarColors.navy,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'You have no missions yet.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: MadarColors.navy.withValues(alpha: 0.5),
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () => context.push('/request'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: MadarColors.teal,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Request New Mission',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            // Offset a bit upwards to account for the space taken by filter chips
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }
}
