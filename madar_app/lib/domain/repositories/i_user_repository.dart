import '../models/user.dart';

abstract class IUserRepository {
  Future<User?> getCurrentUser();
  Future<User> login(String phoneOrEmail, String password);
  Future<void> logout();
}
