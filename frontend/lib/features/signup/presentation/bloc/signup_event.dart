part of 'signup_bloc.dart';

// Registration form actions, including both password inputs and their shared toggle.
@freezed
sealed class SignupEvent with _$SignupEvent {
  const factory SignupEvent.onNameChange(String name) = _onNameChange;
  const factory SignupEvent.onEmailChange(String email) = _onEmailChange;
  const factory SignupEvent.onPasswordChanged(String password) =
      _onPasswordChanged;
  const factory SignupEvent.onConfirmPasswordChanged(String confirmPassword) =
      _onConfirmPasswordChanged;

  const factory SignupEvent.onSignupPressed() = _onSignupPressed;
  const factory SignupEvent.onPasswordToggle() = _isPasswordvisible;
}
