import 'package:flutter/material.dart';
import 'package:flutter_application_12/models/auth_model.dart';
import 'package:flutter_application_12/service/auth_servoce.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? acc;

  Future<void> SignIn({required String email, required String password}) async {
    acc = await AuthServoce.Login(email: email, password: password);
    notifyListeners();
  }
   Future<void> SignUp({  required String email,
    required String password,
    required String conpassword,
    required String username,}) async {
    acc = await AuthServoce.SignUp(email: email,password: password, conpassword: conpassword,username: username);
    notifyListeners();
  }
}
