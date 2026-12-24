import '../../domain/models/mission_request.dart';
import '../../domain/repositories/i_mission_repository.dart';
import '../mocks/mock_data.dart';

class MockMissionRepository implements IMissionRepository {
  @override
  Future<MissionRequest> submitMission(MissionRequest request) async {
    await Future.delayed(const Duration(seconds: 2));
    final newMission = request.copyWith(state: MissionState.pending);
    MockData.missions.add(newMission);
    return newMission;
  }

  @override
  Future<List<MissionRequest>> getUserMissions(String userId) async {
    await Future.delayed(const Duration(seconds: 1));
    return MockData.missions.where((m) => m.userId == userId).toList();
  }

  @override
  Future<MissionRequest?> getMissionById(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    try {
      return MockData.missions.firstWhere((m) => m.id == id);
    } catch (e) {
      return null;
    }
  }
}
