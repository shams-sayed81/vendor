abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess<T> extends AuthState {
  final T? data;
  AuthSuccess([this.data]);
}

class AuthError extends AuthState {
  final String error;
  AuthError({required this.error});
}

class SignUpStepChanged extends AuthState {
  final int step;
  SignUpStepChanged(this.step);
}

class AuthValidationChanged extends AuthState {
  final bool isValid;
  AuthValidationChanged(this.isValid);
}
