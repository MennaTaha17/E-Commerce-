import 'package:e_commerce/feature/auth/data/models/signup_response_model.dart';

abstract class SignUpState {}

class InitialState extends SignUpState{}

class LoadingState extends SignUpState {}

class ErrorState extends SignUpState {
  final String errorMessage;
  ErrorState(this.errorMessage);
}

class SuccessState extends SignUpState {
  final SignupResponseModel response;
  SuccessState(this.response);
}
