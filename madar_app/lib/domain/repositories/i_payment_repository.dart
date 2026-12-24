import '../models/payment.dart';

abstract class IPaymentRepository {
  Future<Payment> processPayment(String missionId, double amount, String currency);
  Future<Payment?> getPaymentByMissionId(String missionId);
}
