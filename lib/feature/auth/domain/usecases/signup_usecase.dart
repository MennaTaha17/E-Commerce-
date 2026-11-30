
import '../repository/auth_repo.dart';

class SignupUseCase {
  final AuthRepository _authRepository;
  SignupUseCase(AuthRepository authRepository)
    : _authRepository = authRepository;
  Future call({
    required String name,
    required String password,
    required String email,
    required String mobileNumber,
  }) => _authRepository.signup(
    name: name,
    password: password,
    mobileNumber: mobileNumber,
    email: email,
  );
}
