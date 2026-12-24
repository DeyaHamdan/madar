class Provider {
  final String id;
  final String name;
  final String description;
  final String logoUrl;
  final double rating;
  final int reviewsCount;
  final double basePricePerHour;
  final String? nextAvailable;
  final String? estimatedPrice;

  const Provider({
    required this.id,
    required this.name,
    required this.description,
    required this.logoUrl,
    required this.rating,
    required this.reviewsCount,
    required this.basePricePerHour,
    this.nextAvailable,
    this.estimatedPrice,
  });
}
