part of 'login_bloc.dart';

// Immutable form values and demo authentication status shared by login and overview.
@freezed
sealed class LoginState with _$LoginState {
  const factory LoginState({
    @Default('') String password,
    @Default('') String email,
    @Default(false) bool isPasswordVisible,
    @Default(ApiStatus.loading) ApiStatus status,
    @Default(false) bool isSuccessful,
    @Default('') String username,
    @Default('') String useremail,

    // Transient submission feedback; the bloc clears it after emitting a result.
    @Default(null) String? errorMessage,
  }) = _LoginState;
}
