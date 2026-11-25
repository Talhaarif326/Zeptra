import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_event.dart';
part 'login_state.dart';
part 'login_bloc.freezed.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(const LoginState()) {
    on<LoginEvent>((event, emit) async {
      await event.map(
        onPasswordChanged: (event) {
          emit(state.copyWith(password: event.password));
        },
        onEmailChanged: (event) {
          emit(state.copyWith(email: event.email));
        },

        onLoginPressed: (event) {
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
          emit(state.copyWith(errorMessage: null));
        },
        onPasswordToggle: (event) {
          emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));
        },
      );
    });
  }
}
