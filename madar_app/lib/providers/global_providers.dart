import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/repositories/i_user_repository.dart';
import '../domain/repositories/i_provider_repository.dart';
import '../domain/repositories/i_mission_repository.dart';
import '../domain/repositories/i_payment_repository.dart';
import '../data/repositories/mock_user_repository.dart';
import '../data/repositories/mock_provider_repository.dart';
import '../data/repositories/mock_mission_repository.dart';
import '../data/repositories/mock_payment_repository.dart';

final userRepositoryProvider = Provider<IUserRepository>((ref) {
  return MockUserRepository();
});

final providerRepositoryProvider = Provider<IProviderRepository>((ref) {
  return MockProviderRepository();
});

final missionRepositoryProvider = Provider<IMissionRepository>((ref) {
  return MockMissionRepository();
});

final paymentRepositoryProvider = Provider<IPaymentRepository>((ref) {
  return MockPaymentRepository();
});
