part of 'signup_bloc.dart';

// Immutable registration input and feedback for the current signup screen.
@freezed
sealed class SignupState with _$SignupState {
  const factory SignupState({
    @Default('') String name,
    @Default('') String email,
    @Default('') String password,
    @Default('') String confirmPassword,
    @Default(false) bool isPasswordVisible,
    @Default(ApiStatus.loading) ApiStatus status,
    // Demo submission status only; this does not establish a login session.
    @Default(false) bool isSuccessful,
    @Default(null) String? successMessage,
    String? errorMessage,
  }) = _SignupState;
}
