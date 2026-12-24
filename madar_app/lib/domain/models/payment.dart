enum PaymentStatus { pending, success, failed }

class Payment {
  final String id;
  final String missionId;
  final double amount;
  final String currency;
  final PaymentStatus status;
  final DateTime createdAt;

  const Payment({
    required this.id,
    required this.missionId,
    required this.amount,
    required this.currency,
    required this.status,
    required this.createdAt,
  });
}
