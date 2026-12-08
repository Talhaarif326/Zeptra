part of 'reset_password_bloc.dart';

@freezed
sealed class ResetPasswordEvent with _$ResetPasswordEvent {
  const factory ResetPasswordEvent.onPasswordChanged(String password) =
      _OnPasswordChanged;
  const factory ResetPasswordEvent.onConfirmPasswordChanged(
    String confirmPassword,
  ) = _OnConfirmPasswordChanged;
  const factory ResetPasswordEvent.onOtpChanged(int otp) = _OnOtpChanged;
  const factory ResetPasswordEvent.onSubmit() = _OnSubmit;
}
