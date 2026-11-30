
import 'package:e_commerce/core/networking/api_result.dart';
import 'package:e_commerce/feature/auth/presentation/auth_cubit/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repository/auth_repo.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  final AuthRepository _authRepository;
  LoginCubit(this._authRepository) : super(InitialState());
  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(LoadingState());
    final result = await _authRepository.login(
      password: password,
      email: email,
    );
    result.when(
      success: (response) => emit(SuccessState(response)),
      failure: (errorMessage) => emit(ErrorState(errorMessage)),
    );
  }
}
