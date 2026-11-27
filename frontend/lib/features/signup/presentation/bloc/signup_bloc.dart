import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:bloc/bloc.dart';

part 'signup_event.dart';
part 'signup_state.dart';
part 'signup_bloc.freezed.dart';

// Track registration inputs and simulate submission without creating a backend user.
class SignupBloc extends Bloc<SignupEvent, SignupState> {
  SignupBloc() : super(SignupState()) {
    on<SignupEvent>((event, emit) async {
      await event.map(
        onNameChange: (event) {
          emit(state.copyWith(name: event.name));
        },
        onEmailChange: (event) {
          emit(state.copyWith(email: event.email));
        },
        onPasswordChanged: (event) {
          emit(state.copyWith(password: event.password));
        },
        onConfirmPasswordChanged: (event) {
          emit(state.copyWith(confirmPassword: event.confirmPassword));
        },
        // Both password fields read the same visibility flag.
        onPasswordToggle: (event) {
          emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));
        },
        // The form checks email and password rules; this handler checks fields are present.
        onSignupPressed: (event) {
          if (state.name.isNotEmpty &&
              state.email.isNotEmpty &&
              state.password.isNotEmpty &&
              state.confirmPassword.isNotEmpty) {
            emit(
              state.copyWith(
                errorMessage: 'signup successful',
                isSuccessful: true,
              ),
            );
          } else {
            emit(state.copyWith(errorMessage: 'Please fill in all fields'));
          }

          // Reset feedback so a later submission can emit the same message again.
          emit(state.copyWith(errorMessage: null));
        },
      );
    });
  }
}
