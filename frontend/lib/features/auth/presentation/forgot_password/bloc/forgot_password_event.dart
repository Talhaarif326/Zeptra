part of 'forgot_password_bloc.dart';

@freezed
sealed class ForgotPasswordEvent with _$ForgotPasswordEvent {
  const factory ForgotPasswordEvent.onEmailChanged({required String email}) =
      _onEmailChanged;
  const factory ForgotPasswordEvent.onSubmitEmails() = _onSubmitEmails;
}
