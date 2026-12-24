import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/models/mission_history_item.dart';
import '../../../domain/models/mission_request.dart';

class MissionHistoryNotifier extends Notifier<List<MissionHistoryItem>> {
  @override
  List<MissionHistoryItem> build() {
    return mockHistoryMissions.map((m) => m.copyWith(isUserCreated: false)).toList();
  }

  void addOrUpdateMission(MissionHistoryItem mission) {
    final index = state.indexWhere((m) => m.id == mission.id);
    if (index != -1) {
      final newState = List<MissionHistoryItem>.from(state);
      newState[index] = mission;
      state = newState;
    } else {
      // Add new mission to the top
      state = [mission, ...state];
    }
  }

  bool get hasActiveUserRequest {
    return state.any((m) =>
        m.isUserCreated &&
        (m.status == MissionState.pending ||
            m.status == MissionState.approved ||
            m.status == MissionState.active));
  }
}

final missionHistoryProvider = NotifierProvider<MissionHistoryNotifier, List<MissionHistoryItem>>(MissionHistoryNotifier.new);
