import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

// Product feature
import '../data/sources/remote/product_remote_data_source.dart';
import '../data/repositories/product_repository_impl.dart';
import '../domain/repositories/product_repository.dart';
import '../domain/usecases/get_products.dart';

// User feature
import '../data/sources/remote/user_remote_data_source.dart';
import '../data/repositories/user_repository_impl.dart';
import '../domain/repositories/user_repository.dart';
import '../domain/usecases/login_user.dart';
import '../presentation/blocs/user_blocs.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  sl.registerLazySingleton(() => Dio());

  // Data sources
  sl.registerLazySingleton(() => ProductRemoteDataSource(sl()));
  sl.registerLazySingleton(() => UserRemoteDataSource(sl()));

  // Repositories
  sl.registerLazySingleton<ProductRepository>(
          () => ProductRepositoryImpl(sl<ProductRemoteDataSource>()));
  sl.registerLazySingleton<UserRepository>(
          () => UserRepositoryImpl(sl<UserRemoteDataSource>()));

  // Use cases
  sl.registerLazySingleton(() => GetProducts(sl<ProductRepository>()));
  sl.registerLazySingleton(() => LoginUser(sl<UserRepository>()));

  // Providers
  sl.registerFactory(() => UserProvider(loginUser: sl<LoginUser>()));
}
