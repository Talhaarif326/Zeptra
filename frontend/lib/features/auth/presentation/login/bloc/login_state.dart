part of 'login_bloc.dart';

// Immutable form values and demo authentication status shared by login and overview.
@freezed
sealed class LoginState with _$LoginState {
  const factory LoginState({
    @Default('') String password,
    @Default('') String email,
    @Default(false) bool isPasswordVisible,
    @Default(ApiStatus.initial) ApiStatus status,
    @Default(false) bool isSuccessful,
    @Default('') String username,
    @Default('') String useremail,

    // The login screen selects the message that matches the submission status.
    @Default(null) String? successMessage,
    @Default(null) String? errorMessage,
  }) = _LoginState;
}
