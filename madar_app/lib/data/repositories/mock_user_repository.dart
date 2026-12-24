import '../../domain/models/user.dart';
import '../../domain/repositories/i_user_repository.dart';
import '../mocks/mock_data.dart';

class MockUserRepository implements IUserRepository {
  @override
  Future<User?> getCurrentUser() async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network
    return MockData.currentUser;
  }

  @override
  Future<User> login(String phoneOrEmail, String password) async {
    await Future.delayed(const Duration(seconds: 2));
    return MockData.currentUser;
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
