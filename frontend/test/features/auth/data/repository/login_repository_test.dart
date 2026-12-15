import 'package:frontend/features/auth/data/model/login_request_model/login_response_model.dart';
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

  group('AuthRepositoryImpl.login', () {
    test('login returns LoginEntity and saves token on success', () async {
      // Arrange
      fakeApi.loginResponseModel = LoginResponseModel(
        data: loginDataModel,
        message: 'Login successful',
      );
      // Act

      final response = await repository.login(loginRequest);

      // Assert

      response.when(
        success: (result) {
          expect(result.name, loginEntity.name);
          expect(result.email, loginEntity.email);
          expect(result.token, loginEntity.token);
          expect(result.message, loginEntity.message);

          expect(fakeApi.loginRequestModel!.email, loginRequest.email);
          expect(fakeApi.loginRequestModel!.password, loginRequest.password);
          expect(tokenStorageService.savedToken, 'test');
        },
        failure: (error) {
          fail('Expected success but got failure: $error');
        },
      );
    });

    test(
      'login returns failure and does not save token when API throws',
      () async {
        // Arrange
        fakeApi.exceptionToThrow = Exception('API Error');
        // Act
        final response = await repository.login(loginRequest);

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

    test('login returns failure when token storage fails to write', () async {
      // Arrange
      fakeApi.loginResponseModel = LoginResponseModel(
        data: loginDataModel,
        message: 'Login successful',
      );
      tokenStorageService.writeError = UnknownApiException(
        message: 'Token storage error',
        statusCode: 500,
      );
      // Act
      final response = await repository.login(loginRequest);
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
