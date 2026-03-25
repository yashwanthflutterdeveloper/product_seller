import '../entities/user.dart';

abstract class UserRepository {
  Future<User> login({required String username, required String password});
}
