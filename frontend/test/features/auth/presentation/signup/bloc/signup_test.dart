import 'package:frontend/features/auth/domain/entity/signup_entity.dart';
import 'package:frontend/features/auth/presentation/signup/bloc/signup_bloc.dart';

import '../../../auth_test_support.dart';

void main() {
  late FakeAuthRepository fakeRepository;
  late SignupBloc signupBloc;
  final signupParams = SignupParams(
    email: 'test@gmail.com',
    name: 'Test User',
    password: 'password',
    confirmPassword: 'password',
  );

  setUp(() {
    fakeRepository = FakeAuthRepository();
    signupBloc = SignupBloc(signupRepository: fakeRepository);
  });

  group('Signup Bloc tests', () {
    blocTest<SignupBloc, SignupState>(
      'emit [loading and success] when the repository return success',
      build: () {
        fakeRepository.signupResult = ApiResult.success(
          SignupEntity(
            email: 'test@gmail.com',
            name: 'Test User',
            message: 'signup successful',
            token: 'test_token',
          ),
        );
        return signupBloc;
      },
      seed: () {
        return SignupState(
          name: signupParams.name,
          email: signupParams.email,
          status: ApiStatus.initial,
          password: signupParams.password,
          confirmPassword: signupParams.confirmPassword,
        );
      },

      act: (bloc) {
        bloc.add(SignupEvent.onSignupPressed());
      },

      expect: () => [
        const SignupState(
          status: ApiStatus.loading,
          email: 'test@gmail.com',
          name: 'Test User',
          password: 'password',
          confirmPassword: 'password',
        ),
        const SignupState(
          status: ApiStatus.success,
          email: 'test@gmail.com',
          name: 'Test User',
          password: 'password',
          confirmPassword: 'password',
          successMessage: 'signup successful',
        ),
      ],
      verify: (_) {
        expect(fakeRepository.capturedSignupParams?.email, signupParams.email);
        expect(fakeRepository.capturedSignupParams?.name, signupParams.name);
        expect(
          fakeRepository.capturedSignupParams?.password,
          signupParams.password,
        );
        expect(
          fakeRepository.capturedSignupParams?.confirmPassword,
          signupParams.confirmPassword,
        );
      },
    );

    blocTest<SignupBloc, SignupState>(
      'emit [loading failure] when the repository return failure',
      build: () {
        fakeRepository.signupResult = ApiResult.failure(
          UnknownApiException(
            statusCode: 500,
            message: 'Internal server error',
          ),
        );
        return signupBloc;
      },
      seed: () {
        return SignupState(
          name: signupParams.name,
          email: signupParams.email,
          status: ApiStatus.initial,
          password: signupParams.password,
          confirmPassword: signupParams.confirmPassword,
        );
      },

      act: (bloc) {
        bloc.add(SignupEvent.onSignupPressed());
      },

      expect: () => [
        const SignupState(
          status: ApiStatus.loading,
          email: 'test@gmail.com',
          name: 'Test User',
          password: 'password',
          confirmPassword: 'password',
        ),
        const SignupState(
          status: ApiStatus.failure,
          email: 'test@gmail.com',
          name: 'Test User',
          password: 'password',
          confirmPassword: 'password',
          errorMessage: 'Internal server error',
        ),
      ],
      verify: (_) {
        expect(fakeRepository.capturedSignupParams?.email, signupParams.email);
        expect(fakeRepository.capturedSignupParams?.name, signupParams.name);
        expect(
          fakeRepository.capturedSignupParams?.password,
          signupParams.password,
        );
        expect(
          fakeRepository.capturedSignupParams?.confirmPassword,
          signupParams.confirmPassword,
        );
      },
    );
  });
}
