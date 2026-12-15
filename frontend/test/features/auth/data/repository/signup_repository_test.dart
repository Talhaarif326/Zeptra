import 'package:frontend/features/auth/data/model/signup_request_model/signup_response_model.dart';
import 'package:frontend/features/auth/data/repository/auth_repository_impl.dart';

import '../../auth_test_support.dart';

void main() {
  late FakeTokenStorage tokenStorageService;
  late FakeAuthApiService fakeApi;
  late AuthRepositoryImpl repository;

  setUp(() {
    tokenStorageService = FakeTokenStorage();
    fakeApi = FakeAuthApiService();

    repository = AuthRepositoryImpl(
      apiService: fakeApi,
      tokenStorageService: tokenStorageService,
    );
  });

  group('AuthRepositoryImpl.signup', () {
    test('signup Repository returns Signup Entity from Api', () async {
      // Arrange
      fakeApi.signupResponseModel = SignupResponseModel(
        data: signupDataModel,
        message: 'signup Successful',
        status: 'success',
        statusCode: 200,
      );
      // Act

      final response = await repository.signup(signupRequest);
      // Assert
      response.when(
        success: (result) {
          expect(result.name, signupEntity.name);
          expect(result.email, signupEntity.email);
          expect(result.token, signupEntity.token);
          expect(result.message, signupEntity.message);

          expect(fakeApi.signupRequestModel!.email, signupRequest.email);
          expect(fakeApi.signupRequestModel!.name, signupRequest.name);
          expect(fakeApi.signupRequestModel!.password, signupRequest.password);
          expect(
            fakeApi.signupRequestModel!.confirmPassword,
            signupRequest.confirmPassword,
          );
          expect(tokenStorageService.savedToken, 'test');
        },
        failure: (error) {
          fail('Expected success but got failure: $error');
        },
      );
    });

    test(
      'signup returns failure and does not save token when API throws',
      () async {
        // Arrange
        fakeApi.exceptionToThrow = Exception('API Error');
        // Act
        final response = await repository.signup(signupRequest);

        // Assert
        response.when(
          success: (_) => fail('Expected failure but got success'),
          failure: (error) {
            expect(error, isNotNull);
            expect(tokenStorageService.savedToken, isNull);
          },
        );
      },
    );

    test('signup returns failure when token storage fails to write', () async {
      // Arrange
      fakeApi.signupResponseModel = SignupResponseModel(
        data: signupDataModel,
        message: 'Signup successful',
        status: 'success',
        statusCode: 200,
      );
      tokenStorageService.writeError = UnknownApiException(
        message: 'Token storage error',
        statusCode: 500,
      );
      // Act
      final response = await repository.signup(signupRequest);
      // Assert

      response.when(
        success: (_) => fail("Expected fail but Got success"),
        failure: (error) {
          expect(error, isNotNull);
          expect(tokenStorageService.savedToken, isNull);
        },
      );
    });
  });
}
