import 'package:e_commerce/feature/auth/data/models/login_response_model.dart';
import 'package:e_commerce/feature/auth/data/models/signup_response_model.dart';
import 'package:flutter/cupertino.dart';

abstract class AuthDataSource {
  Future<LoginResponseModel> login({
    required String name,
    required String password,
  });
  Future <SignupResponseModel>signup({
    required String name,
    required String email,
    required String phone,
    required String password,
});
}
