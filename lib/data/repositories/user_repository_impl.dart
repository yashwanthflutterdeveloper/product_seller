import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';
import '../sources/remote/user_remote_data_source.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;

  UserRepositoryImpl(this.remoteDataSource);

  @override
  Future<User> login({required String username, required String password}) {
    return remoteDataSource.login(username, password);
  }
}
