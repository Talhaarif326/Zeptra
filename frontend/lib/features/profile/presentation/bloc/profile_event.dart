part of 'profile_bloc.dart';

@freezed
sealed class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.onUsernameChanged({@Default('') String username}) =
      _onUsernameChanged;
  const factory ProfileEvent.onUseremailChanged({@Default('') String useremail}) =
      _onUseremailChanged;
  const factory ProfileEvent.onUpdate() = _onUpdate;
}
