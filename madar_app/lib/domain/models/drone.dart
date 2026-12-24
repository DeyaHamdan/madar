class Drone {
  final String id;
  final String providerId;
  final String modelName;
  final String registrationNumber;
  final List<String> capabilities;

  const Drone({
    required this.id,
    required this.providerId,
    required this.modelName,
    required this.registrationNumber,
    required this.capabilities,
  });
}
