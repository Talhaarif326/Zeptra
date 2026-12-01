part of 'splash_bloc.dart';

// Start the demo splash delay; the event name reserves a future auth-check step.
@freezed
sealed class SplashEvent with _$SplashEvent {
  const factory SplashEvent.checkAuthStatus() = _CheckAuthStatus;
  const factory SplashEvent.isAuthenticated() = _IsAuthenticated;
}
