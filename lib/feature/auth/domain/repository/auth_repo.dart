import 'package:e_commerce/core/networking/api_constants.dart';
import 'package:e_commerce/core/networking/api_result.dart';
import 'package:e_commerce/feature/auth/data/models/login_response_model.dart';
import 'package:e_commerce/feature/auth/data/models/signup_response_model.dart';

abstract class AuthRepository {
  Future<ApiResult<LoginResponseModel>> login({
    required String email,
    required String password,
  });
  Future<ApiResult<SignupResponseModel>> signup({
    required String name,
    required String password,
    required String mobileNumber,
    required String email,
    String? rePassword,
  });
}
