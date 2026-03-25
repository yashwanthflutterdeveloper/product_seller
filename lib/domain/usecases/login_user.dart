import '../repositories/user_repository.dart';
import '../entities/user.dart';

class LoginUser {
  final UserRepository repository;

  LoginUser(this.repository);

  Future<User> call({required String username, required String password}) {
    return repository.login(username: username, password: password);
  }
}
