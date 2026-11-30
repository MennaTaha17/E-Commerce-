import 'package:e_commerce/core/networking/api_result.dart';
import 'package:e_commerce/feature/auth/domain/repository/auth_repo.dart';
import 'package:e_commerce/feature/auth/presentation/auth_cubit/sign_up_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
@injectable
class SignUpCubit extends Cubit<SignUpState> {
  final AuthRepository _authRepository;
  SignUpCubit(this._authRepository) : super(InitialState());
  Future<void> signup({
    required String name,
    required String mobileNumber,
    required String email,
    required String password,
     String? rePassword,
  }) async {
    emit(LoadingState());
    final result = await _authRepository.signup(
      name: name,
      password: password,
      mobileNumber: mobileNumber,
      email: email,
      rePassword:rePassword??password,
    );
    result.when(
      success: (response) => emit(SuccessState(response)),
      failure: (errorMessage) => emit(ErrorState(errorMessage)),
    );
  }
}
