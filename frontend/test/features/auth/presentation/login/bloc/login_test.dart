import 'package:frontend/features/auth/domain/entity/login_entity.dart';
import 'package:frontend/features/auth/presentation/login/bloc/login_bloc.dart';

import '../../../auth_test_support.dart';

void main() {
  late FakeAuthRepository fakeRepository;
  late LoginBloc loginBloc;

  final loginParams = LoginParams(
    email: 'test@gmail.com',
    password: 'password',
  );
  setUp(() {
    fakeRepository = FakeAuthRepository();
    loginBloc = LoginBloc(authRepository: fakeRepository);
  });

  group('Bloc Test for Success', () {
    blocTest<LoginBloc, LoginState>(
      'emits [loading , success] when repository returns success',
      build: () {
        fakeRepository.loginResult = ApiResult.success(
          LoginEntity(
            email: loginParams.email,
            token: 'test',
            message: 'login Successful',
            name: 'Test User',
          ),
        );
        return loginBloc;
      },

      // Start with a completed form to test submission independently of typing.
      seed: () {
        return LoginState(
          email: loginParams.email,
          password: loginParams.password,
          status: ApiStatus.initial,
        );
      },
      act: (bloc) {
        bloc.add(LoginEvent.onLoginPressed());
      },

      expect: () {
        return [
          const LoginState(
            email: 'test@gmail.com',
            password: 'password',
            status: ApiStatus.loading,
          ),
          const LoginState(
            email: 'test@gmail.com',
            password: 'password',
            useremail: 'test@gmail.com',
            username: 'Test User',
            status: ApiStatus.success,
            // Leaving errorMessage null catches success text sent as an error.
            successMessage: 'login Successful',
          ),
        ];
      },
      verify: (_) {
        expect(fakeRepository.capturedLoginParams?.email, loginParams.email);
        expect(
          fakeRepository.capturedLoginParams?.password,
          loginParams.password,
        );
      },
    );

    blocTest<LoginBloc, LoginState>(
      'emits [loading, failure] when repository returns failure',
      build: () {
        fakeRepository.loginResult = ApiResult.failure(
          UnknownApiException(message: 'An error occurred', statusCode: 500),
        );
        return loginBloc;
      },
      seed: () {
        return LoginState(
          email: loginParams.email,
          password: loginParams.password,
          status: ApiStatus.initial,
        );
      },

      act: (bloc) {
        bloc.add(LoginEvent.onLoginPressed());
      },
      expect: () {
        return [
          LoginState(
            email: 'test@gmail.com',
            password: 'password',
            status: ApiStatus.loading,
          ),
          LoginState(
            email: 'test@gmail.com',
            password: 'password',
            status: ApiStatus.failure,
            errorMessage: 'An error occurred',
          ),
        ];
      },

      verify: (_) {
        expect(fakeRepository.capturedLoginParams?.email, loginParams.email);
        expect(
          fakeRepository.capturedLoginParams?.password,
          loginParams.password,
        );
      },
    );
  });
}
