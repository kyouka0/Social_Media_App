import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_12/models/auth_model.dart';

class AuthServoce {
  static Dio dio = Dio();
  static Future<AuthModel> Login({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        'https://socialmediaapi.runasp.net/api/Account/Login',
        data: {"email": email, "password": password},
      );
      return AuthModel.fromJson(response.data);
    } on DioException catch (er) {
      throw Exception(er);
    } catch (er) {
      throw (er);
    }
  }

  static Future<AuthModel> SignUp({
    required String email,
    required String password,
    required String conpassword,
    required String username,
  }) async {
    try {
      Response response = await dio.post(
        'https://socialmediaapi.runasp.net/api/Account/Signup',
        data: {
          "email": email,
          "password": password,
          "confirmPassword": conpassword,
          "userName": username,
        },
      );
      return AuthModel.fromJson(response.data);
    } on DioException catch (er) {
      throw Exception(er);
    } catch (er) {
      throw (er);
    }
  }
}
