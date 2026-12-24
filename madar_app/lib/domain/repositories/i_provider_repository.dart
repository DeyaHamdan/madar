import '../models/provider.dart';

abstract class IProviderRepository {
  Future<List<Provider>> getProviders();
  Future<Provider?> getProviderById(String id);
}
