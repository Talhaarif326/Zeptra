part of 'splash_bloc.dart';

// Despite its name, isLoading becomes true when the splash delay finishes.
@freezed
sealed class SplashState with _$SplashState {
  const factory SplashState({
    @Default(false) bool isLoading,
    @Default(false) bool isAuthenticated,
    @Default('') String username,
    @Default('') String useremail,
  }) = _SplashState;
}
