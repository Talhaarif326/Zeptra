part of 'login_bloc.dart';

@freezed
sealed class LoginState with _$LoginState {
  const factory LoginState({
    @Default('') String password,
    @Default('') String email,
    @Default(false) bool isPasswordVisible,
    @Default(false) bool isSuccessful,

    @Default(null) String? errorMessage,
  }) = _LoginState;
}
