class TrackingSession {
  final String id;
  final String missionId;
  final String droneId;
  final String operatorId;
  final double currentLatitude;
  final double currentLongitude;
  final double altitude;
  final double speed;
  final double batteryLevel;

  const TrackingSession({
    required this.id,
    required this.missionId,
    required this.droneId,
    required this.operatorId,
    required this.currentLatitude,
    required this.currentLongitude,
    required this.altitude,
    required this.speed,
    required this.batteryLevel,
  });
}
