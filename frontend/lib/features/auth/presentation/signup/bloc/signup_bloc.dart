import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:bloc/bloc.dart';
import 'package:frontend/core/apistatus/api_status.dart';

import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/features/auth/domain/repository/auth_repository.dart';
import 'package:frontend/features/auth/domain/usercases/auth_request_model.dart';

part 'signup_event.dart';
part 'signup_state.dart';
part 'signup_bloc.freezed.dart';

// Track registration inputs and simulate submission without creating a backend user.
class SignupBloc extends Bloc<SignupEvent, SignupState> {
  final AuthRepository _signupRepository;
  SignupBloc({required this._signupRepository}) : super(SignupState()) {
    on<SignupEvent>((event, emit) async {
      await event.map(
        onNameChange: (event) {
          emit(
            state.copyWith(
              name: event.name,
              status: ApiStatus.initial,
              errorMessage: null,
            ),
          );
        },
        onEmailChange: (event) {
          emit(
            state.copyWith(
              email: event.email,
              status: ApiStatus.initial,
              errorMessage: null,
            ),
          );
        },
        onPasswordChanged: (event) {
          emit(
            state.copyWith(
              password: event.password,
              status: ApiStatus.initial,
              errorMessage: null,
            ),
          );
        },
        onConfirmPasswordChanged: (event) {
          emit(
            state.copyWith(
              confirmPassword: event.confirmPassword,
              status: ApiStatus.initial,
              errorMessage: null,
            ),
          );
        },
        // Both password fields read the same visibility flag.
        onPasswordToggle: (event) {
          emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));
        },
        // The form checks email and password rules; this handler checks fields are present.
        onSignupPressed: (event) async {
          emit(state.copyWith(status: ApiStatus.loading));
          final requestModel = SignupParams(
            name: state.name,
            email: state.email,
            password: state.password,
            confirmPassword: state.confirmPassword,
          );
          final response = await _signupRepository.signup(requestModel);

          response.when(
            success: (data) {
              emit(
                state.copyWith(
                  status: ApiStatus.success,
                  name: data.name,
                  email: data.email,
                  errorMessage: data.message,
                ),
              );
            },
            failure: (error) {
              emit(
                state.copyWith(
                  status: ApiStatus.failure,
                  errorMessage: error.message,
                ),
              );
            },
          );
        },
      );
    });
  }
}
