part of 'profile_bloc.dart';

@freezed
sealed class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.onUsernameChanged({@Default('') String username}) =
      _onUsernameChanged;
  const factory ProfileEvent.onUseremailChanged({
    @Default('') String useremail,
  }) = _onUseremailChanged;
  const factory ProfileEvent.onUpdateProfile() = _onUpdateProfile;
  const factory ProfileEvent.onCurrentPasswordChanged({
    @Default('') String currentPassword,
  }) = _onCurrentPasswordChanged;
  const factory ProfileEvent.onNewPasswordChanged({
    @Default('') String newPassword,
  }) = _onNewPasswordChanged;
  const factory ProfileEvent.onConfirmPasswordChanged({
    @Default('') String confirmPassword,
  }) = _onConfirmPasswordChanged;
  const factory ProfileEvent.onUpdatePassword() = _onUpdatePassword;
}
