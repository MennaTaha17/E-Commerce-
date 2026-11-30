import 'package:dio/dio.dart';
import 'package:e_commerce/feature/auth/data/data_sources/auth_data_source.dart';
import 'package:e_commerce/feature/auth/data/models/login_response_model.dart';
import 'package:e_commerce/feature/auth/data/models/signup_response_model.dart';

import '../../../../core/networking/api_constants.dart';

class AuthRemoteData implements AuthDataSource {
  final Dio _dio;
  AuthRemoteData(this._dio);
  @override
  Future<LoginResponseModel> login({
    required String name,
    required String password,
  }) {
    // TODO: implement login
    throw UnimplementedError();
  }

  @override
  Future<SignupResponseModel> signup({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async
  {
    final response = await _dio.post(ApiConstants.signUpURL, data: {
      'name': name,
      'email': email,
      'phone': phone,
      'password': password
    });
    if(response.statusCode == 200 || response.statusCode == 201){
      return SignupResponseModel.fromJson(response.data);
    }else{
      throw Exception(response.data['message']);
    }
  }
}
