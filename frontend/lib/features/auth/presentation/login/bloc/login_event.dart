part of 'login_bloc.dart';

// UI actions: update credentials, submit sign-in, or toggle password visibility.
@freezed
sealed class LoginEvent with _$LoginEvent {
  const factory LoginEvent.onPasswordChanged({@Default('') String password}) =
      _onPasswordChanged;
  const factory LoginEvent.onEmailChanged({@Default('') String email}) =
      _onEmailChanged;
  const factory LoginEvent.onLoginPressed() = _onLoginPressed;
  const factory LoginEvent.onPasswordToggle() = _onPasswordToggle;
}
