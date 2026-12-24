import 'provider.dart';

enum MissionState { draft, pending, approved, active, completed, rejected }

class MissionRequest {
  final String id;
  final String userId;
  final String category;
  final DateTime? scheduledDate;
  final double? latitude;
  final double? longitude;
  final String? locationAddress;
  final Provider? selectedProvider;
  final MissionState state;
  final double? estimatedAltitude;
  final String? missionPurpose;
  final List<String> specialRequirements;
  
  // New dynamic fields
  final String? selectedDateLabel;
  final String? selectedTimeRange;
  final String? selectedDuration;
  final String? selectedDroneName;
  final String? selectedDroneImagePath;
  final String? selectedDroneCostPerHour;
  final String? attachmentName;
  final String? displayId;
  final String? serviceDescription;
  final String? serviceIconPath;

  const MissionRequest({
    required this.id,
    required this.userId,
    this.category = '',
    this.scheduledDate,
    this.latitude,
    this.longitude,
    this.locationAddress,
    this.selectedProvider,
    this.state = MissionState.draft,
    this.estimatedAltitude,
    this.missionPurpose,
    this.specialRequirements = const [],
    this.selectedDateLabel,
    this.selectedTimeRange,
    this.selectedDuration,
    this.selectedDroneName,
    this.selectedDroneImagePath,
    this.selectedDroneCostPerHour,
    this.attachmentName,
    this.displayId,
    this.serviceDescription,
    this.serviceIconPath,
  });

  MissionRequest copyWith({
    String? category,
    DateTime? scheduledDate,
    double? latitude,
    double? longitude,
    String? locationAddress,
    Provider? selectedProvider,
    MissionState? state,
    double? estimatedAltitude,
    String? missionPurpose,
    List<String>? specialRequirements,
    String? selectedDateLabel,
    String? selectedTimeRange,
    String? selectedDuration,
    String? selectedDroneName,
    String? selectedDroneImagePath,
    String? selectedDroneCostPerHour,
    String? attachmentName,
    String? displayId,
    String? serviceDescription,
    String? serviceIconPath,
  }) {
    return MissionRequest(
      id: id,
      userId: userId,
      category: category ?? this.category,
      scheduledDate: scheduledDate ?? this.scheduledDate,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      locationAddress: locationAddress ?? this.locationAddress,
      selectedProvider: selectedProvider ?? this.selectedProvider,
      state: state ?? this.state,
      estimatedAltitude: estimatedAltitude ?? this.estimatedAltitude,
      missionPurpose: missionPurpose ?? this.missionPurpose,
      specialRequirements: specialRequirements ?? this.specialRequirements,
      selectedDateLabel: selectedDateLabel ?? this.selectedDateLabel,
      selectedTimeRange: selectedTimeRange ?? this.selectedTimeRange,
      selectedDuration: selectedDuration ?? this.selectedDuration,
      selectedDroneName: selectedDroneName ?? this.selectedDroneName,
      selectedDroneImagePath: selectedDroneImagePath ?? this.selectedDroneImagePath,
      selectedDroneCostPerHour: selectedDroneCostPerHour ?? this.selectedDroneCostPerHour,
      attachmentName: attachmentName ?? this.attachmentName,
      displayId: displayId ?? this.displayId,
      serviceDescription: serviceDescription ?? this.serviceDescription,
      serviceIconPath: serviceIconPath ?? this.serviceIconPath,
    );
  }
}
