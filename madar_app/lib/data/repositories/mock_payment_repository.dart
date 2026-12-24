import 'package:uuid/uuid.dart';
import '../../domain/models/payment.dart';
import '../../domain/repositories/i_payment_repository.dart';

class MockPaymentRepository implements IPaymentRepository {
  final List<Payment> _payments = [];
  final _uuid = const Uuid();

  @override
  Future<Payment> processPayment(String missionId, double amount, String currency) async {
    await Future.delayed(const Duration(seconds: 2));
    final payment = Payment(
      id: _uuid.v4(),
      missionId: missionId,
      amount: amount,
      currency: currency,
      status: PaymentStatus.success,
      createdAt: DateTime.now(),
    );
    _payments.add(payment);
    return payment;
  }

  @override
  Future<Payment?> getPaymentByMissionId(String missionId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    try {
      return _payments.firstWhere((p) => p.missionId == missionId);
    } catch (e) {
      return null;
    }
  }
}
