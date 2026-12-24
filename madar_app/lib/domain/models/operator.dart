class Operator {
  final String id;
  final String providerId;
  final String fullName;
  final String licenseNumber;
  final String profileImageUrl;
  final double rating;

  const Operator({
    required this.id,
    required this.providerId,
    required this.fullName,
    required this.licenseNumber,
    this.profileImageUrl = '',
    required this.rating,
  });
}
