part of 'forgot_password_bloc.dart';

@freezed
sealed class ForgotPasswordState with _$ForgotPasswordState {
  const factory ForgotPasswordState({
    @Default(ApiStatus.initial) ApiStatus status,
    @Default('') String? email,
    @Default(null) String? message,
  }) = _ForgotPasswordState;
}
