import 'package:dio/dio.dart';
import 'package:e_commerce/core/networking/api_constants.dart';
import 'package:e_commerce/feature/auth/data/models/login_response_model.dart';
import 'package:e_commerce/feature/auth/data/models/signup_response_model.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_error_model.dart';
import '../../../../core/networking/api_result.dart';
import '../../domain/repository/auth_repo.dart';

@Injectable(as: AuthRepository)
class AuthImplRepostory implements AuthRepository {
  final Dio _dio;

  AuthImplRepostory(this._dio);

  @override
  Future<ApiResult<LoginResponseModel>> login({
    required String email,
    required String password,
  }) async{
   try{ final response = await _dio.post(ApiConstants.loginBaseURL,data: {
      "email":email,
      "password":password
    });
    final model = LoginResponseModel.fromJson(response.data);
    return ApiResult.success(model);
  } on DioException catch (e) {
  return ApiResult.failure(_extractErrorMessage(e));
  } catch (e) {
  return const ApiResult.failure('حدث خطأ غير متوقع، حاول مرة أخرى.');
  }
  }

  @override
  Future<ApiResult<SignupResponseModel>> signup({
    required String name,
    required String password,
    required String mobileNumber,
    required String email,
    String? rePassword,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.signUpURL,
        data: {
          "name": name,
          "email": email,
          "password": password,
          "rePassword": password,
          "phone": mobileNumber,
        },
      );
      final model = SignupResponseModel.fromJson(response.data);
      return ApiResult.success(model);
    } on DioException catch (e) {
      return ApiResult.failure(_extractErrorMessage(e));
    } catch (e) {
      return const ApiResult.failure('حدث خطأ غير متوقع، حاول مرة أخرى.');
    }
  }

  String _extractErrorMessage(DioException e) {
    final data = e.response?.data;
    if (data is Map<String, dynamic>) {
      final errorModel = ApiErrorModel.fromJson(data);
      if (errorModel.errorMessage != null &&
          errorModel.errorMessage!.isNotEmpty) {
        return errorModel.errorMessage!;
      }
    }
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'انتهت مهلة الاتصال، حاول مرة أخرى.';
      case DioExceptionType.connectionError:
        return 'تأكد من اتصالك بالإنترنت.';
      case DioExceptionType.cancel:
        return 'تم إلغاء الطلب.';
      default:
        return 'تعذر الاتصال بالخادم، حاول لاحقًا.';
    }
  }
}
