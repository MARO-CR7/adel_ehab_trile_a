import 'package:adel_ehab_trile_a/Models/auth_model.dart';
import 'package:adel_ehab_trile_a/Services/auth_services.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? auth;

  Future<bool> LoginUser({
    required String email,
    required String password,
  }) async {
    final temp = await AuthServices.login(email: email, password: password);
    auth = temp;
    return temp.status;
  }

  Future<bool> Signin({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    final temp = await AuthServices.sign(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );
    auth = temp;
    notifyListeners();
    return temp.status;
  }
}
