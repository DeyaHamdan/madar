import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../domain/models/mission_request.dart';
import '../../../domain/models/provider.dart' as models;

const _uuid = Uuid();

class MissionWizardNotifier extends Notifier<MissionRequest> {
  @override
  MissionRequest build() {
    // Initialize an empty draft mission.
    return MissionRequest(
      id: _uuid.v4(),
      userId: 'user-123', // Mock user ID
      state: MissionState.draft,
    );
  }

  void updateCategory({
    required String category,
    String? description,
    String? iconPath,
  }) {
    state = state.copyWith(
      category: category,
      serviceDescription: description,
      serviceIconPath: iconPath,
    );
  }

  void updateLocation({double? lat, double? lng, String? address}) {
    state = state.copyWith(
      latitude: lat,
      longitude: lng,
      locationAddress: address,
    );
  }

  void updateSchedule({
    DateTime? date,
    String? selectedDateLabel,
    String? selectedTimeRange,
    String? selectedDuration,
  }) {
    state = state.copyWith(
      scheduledDate: date,
      selectedDateLabel: selectedDateLabel,
      selectedTimeRange: selectedTimeRange,
      selectedDuration: selectedDuration,
    );
  }

  void updateDetails({
    double? estimatedAltitude,
    String? missionPurpose,
    List<String>? specialRequirements,
    String? attachmentName,
  }) {
    state = state.copyWith(
      estimatedAltitude: estimatedAltitude,
      missionPurpose: missionPurpose,
      specialRequirements: specialRequirements,
      attachmentName: attachmentName,
    );
  }

  void updateProvider(models.Provider provider) {
    state = state.copyWith(selectedProvider: provider);
  }

  void updateDrone({
    required String droneName,
    required String imagePath,
    required String costPerHour,
  }) {
    state = state.copyWith(
      selectedDroneName: droneName,
      selectedDroneImagePath: imagePath,
      selectedDroneCostPerHour: costPerHour,
    );
  }

  void updateDisplayId(String id) {
    state = state.copyWith(displayId: id);
  }

  void reset() {
    state = MissionRequest(
      id: _uuid.v4(),
      userId: 'user-123',
      state: MissionState.draft,
    );
  }
}

final missionWizardProvider =
    NotifierProvider<MissionWizardNotifier, MissionRequest>(() {
  return MissionWizardNotifier();
});

class WizardStepNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void setStep(int step) {
    state = step;
  }
}

final wizardStepProvider = NotifierProvider<WizardStepNotifier, int>(WizardStepNotifier.new);
