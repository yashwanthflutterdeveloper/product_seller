import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:product_seller/domain/repositories/user_repository.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/login_user.dart';

class UserProvider extends ChangeNotifier {
  final LoginUser loginUser;
  User? _user;

  UserProvider({required this.loginUser});

  User? get user => _user;

  Future<bool> login(String username, String password) async {
    final getIt = GetIt.instance;
    try {
      _user = (await getIt<UserRepository>().login(username: username,password: password)) as User?;
      notifyListeners();
      return true;
    } catch (_) {
      return false;
    }
  }

  void logout() {
    _user = null;
    notifyListeners();
  }
}
