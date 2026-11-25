part of 'signup_bloc.dart';

@freezed
sealed class SignupState with _$SignupState {
  const factory SignupState({
    @Default('') String name,
    @Default('') String email,
    @Default('') String password,
    @Default('') String confirmPassword,
    @Default(false) bool isPasswordVisible,
    @Default(false) bool isSuccessful,
    String? errorMessage,
  }) = _SignupState;
}
