part of 'profile_bloc.dart';

@freezed
sealed class ProfileState with _$ProfileState {
  const factory ProfileState({
    @Default(ApiStatus.initial) ApiStatus status,
    @Default('') String username,
    @Default('') String useremail,
    @Default('') String currentPassword,
    @Default('') String newPassword,
    @Default('') String confirmPassword,
    @Default('') String message,
    @Default('') String errorMessage,
  }) = _ProfileState;
}
