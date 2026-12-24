import '../models/mission_request.dart';

abstract class IMissionRepository {
  Future<MissionRequest> submitMission(MissionRequest request);
  Future<List<MissionRequest>> getUserMissions(String userId);
  Future<MissionRequest?> getMissionById(String id);
}
