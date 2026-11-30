
import '../repository/auth_repo.dart';

class LoginUseCase {
  final AuthRepository _authRepository;
  LoginUseCase({required AuthRepository authRepository})
    : _authRepository = authRepository;
  Future call({required String email, required String password}) =>
      _authRepository.login(email: email, password: password);
}
