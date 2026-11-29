import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

// Event and state definitions share this library; Freezed generates their helpers.
part 'login_event.dart';
part 'login_state.dart';
part 'login_bloc.freezed.dart';

// Hold form input and the in-memory demo sign-in result; no API is called yet.
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(const LoginState()) {
    on<LoginEvent>((event, emit) async {
      // Route each event to its handler and emit updated immutable state.
      await event.map(
        onPasswordChanged: (event) {
          emit(state.copyWith(password: event.password));
        },
        onEmailChanged: (event) {
          emit(state.copyWith(email: event.email));
        },

        onLoginPressed: (event) {
          // Temporary credentials let the UI preview the logged-in profile.
          String dummyPassword = 'password123';
          String dummyEmail = "user@example.com";

          if (state.password == dummyPassword && state.email == dummyEmail) {
            emit(
              state.copyWith(
                errorMessage: "Login successful",
                isSuccessful: true,
              ),
            );
          } else {
            emit(
              state.copyWith(
                errorMessage: "Invalid email or password",
                isSuccessful: false,
              ),
            );
          }
          // Clear the transient message after publishing the submission result.
          emit(state.copyWith(errorMessage: null));
        },
        onPasswordToggle: (event) {
          emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));
        },
      );
    });
  }
}
