import 'package:e_commerce/feature/auth/data/models/login_response_model.dart';

abstract class LoginState {}

class InitialState extends LoginState {}

class LoadingState extends LoginState {}

class SuccessState extends LoginState {
  final LoginResponseModel responseModel;
  SuccessState(this.responseModel);
}

class ErrorState extends LoginState {
  final String errorMessage;
  ErrorState(this.errorMessage);
}
