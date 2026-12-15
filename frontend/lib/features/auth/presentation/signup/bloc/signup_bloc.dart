import 'package:frontend/core/presentation/bloc_support.dart';
import 'package:frontend/features/auth/domain/params/auth_params.dart';
import 'package:frontend/features/auth/domain/repository/auth_repository.dart';

part 'signup_event.dart';
part 'signup_state.dart';
part 'signup_bloc.freezed.dart';

// Track registration inputs and expose the repository signup outcome to the form.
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
        // Submit the current state after form validation and surface backend failures.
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
                  successMessage: data.message,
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
