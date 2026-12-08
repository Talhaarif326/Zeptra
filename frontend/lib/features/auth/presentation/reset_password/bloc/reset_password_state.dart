part of 'reset_password_bloc.dart';

@freezed
sealed class ResetPasswordState with _$ResetPasswordState {
  const factory ResetPasswordState({
    @Default(ApiStatus.initial) ApiStatus status,
    @Default(null) String? message,
    @Default('') String password,
    @Default('') String confirmPassword,
    @Default(0) int otp,
  }) = _ResetPasswordState;
}
