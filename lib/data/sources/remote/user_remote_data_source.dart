import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:product_seller/domain/entities/user.dart';

class UserRemoteDataSource {
  final Dio dio;

  UserRemoteDataSource(this.dio);

  Future<User> login(String username, String password) async {
    try {
      final response = await dio.post(
        'https://fakestoreapi.com/auth/login',
        data: {'username': username, 'password': password},
      );
      debugPrint('🔹 Status code: ${response.statusCode}');
      debugPrint('🔹 Response data: ${response.data}');
      if ((response.statusCode == 200 || response.statusCode == 201) && response.data['token'] != null) {
        return User(
          username: username,
          email: '', // FakeStore API doesn't return email
          token: response.data['token'],
        );
      } else {
        throw Exception('Login failed');
      }
    }
    catch (e) {
      debugPrint('❌ Login exception: $e');
      rethrow;
    }
  }
}
