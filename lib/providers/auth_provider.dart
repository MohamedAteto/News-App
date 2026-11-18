import 'package:flutter/material.dart';
import 'package:news_app/models/auth_model.dart';
import 'package:news_app/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? auth;

  Future<bool> userLogin({
    required String email,
    required String password,
  }) async {
    final response = await AuthService.login(email: email, password: password);
    auth = response;
    return response.status;
  }

  Future<bool> userRegister({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    final response = await AuthService.register(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );
    auth = response;
    return response.status;
  }
}
