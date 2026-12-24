import '../../domain/models/provider.dart';
import '../../domain/repositories/i_provider_repository.dart';
import '../mocks/mock_data.dart';

class MockProviderRepository implements IProviderRepository {
  @override
  Future<List<Provider>> getProviders() async {
    await Future.delayed(const Duration(seconds: 1));
    return MockData.providers;
  }

  @override
  Future<Provider?> getProviderById(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    try {
      return MockData.providers.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }
}
