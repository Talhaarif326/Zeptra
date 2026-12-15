import 'package:frontend/core/network/repository_support.dart';
import 'package:frontend/core/storage/token_storage_service.dart';
import 'package:frontend/features/auth/data/auth_mappers.dart';
import 'package:frontend/features/auth/data/auth_models.dart';
import 'package:frontend/features/auth/data/datasource/auth_api_service.dart';
import 'package:frontend/features/auth/domain/auth_types.dart';
import 'package:frontend/features/auth/domain/repository/auth_repository.dart';

// Translate domain inputs into API requests and persist tokens before reporting success.
class AuthRepositoryImpl extends AuthRepository {
  final AuthApiService apiService;
  final TokenStorageService _tokenStorageService;

  AuthRepositoryImpl({
    required this.apiService,
    required this._tokenStorageService,
  });

  @override
  Future<ApiResult<SignupEntity>> signup(SignupParams params) {
    final requestModel = SignupRequestModel(
      name: params.name,
      email: params.email,
      password: params.password,
      confirmPassword: params.confirmPassword,
    );
    return apiSafeCall(() async {
      final response = await apiService.signup(requestModel);
      if (response.data.token.isNotEmpty) {
        final tokenResult = await _tokenStorageService.writeAccessToken(
          response.data.token,
        );
        // A successful HTTP response is not a completed session if token storage fails.
        if (tokenResult is ApiFailure) {
          throw tokenResult.error;
        }
      }
      return response.toEntity();
    });
  }

  @override
  Future<ApiResult<LoginEntity>> login(LoginParams params) {
    final requestModel = LoginRequestModel(
      email: params.email,
      password: params.password,
    );

    return apiSafeCall(() async {
      final response = await apiService.login(requestModel);
      if (response.data.token.isNotEmpty) {
        final tokenResult = await _tokenStorageService.writeAccessToken(
          response.data.token,
        );
        // A successful HTTP response is not a completed session if token storage fails.
        if (tokenResult is ApiFailure) {
          throw tokenResult.error;
        }
      }
      return response.toEntity();
    });
  }

  @override
  Future<ApiResult<String>> forgotPassword(String email) {
    final requestModel = ForgotPasswordRequestModel(email: email);
    return apiSafeCall(() async {
      final response = await apiService.forgotPassword(requestModel);
      if (response.status == 'success' || response.statusCode == 200) {
        return response.message;
      }
      throw (message: response.message, statusCode: response.statusCode);
    });
  }

  @override
  Future<ApiResult<ResetPasswordEntity>> resetPassword(
    String token,
    ResetPasswordParams params,
  ) {
    return apiSafeCall(() async {
      final requestModel = ResetPasswordRequestModel(
        password: params.password,
        confirmPassword: params.confirmPassword,
      );
      final response = await apiService.resetPassword(token, requestModel);

      if (response.data?.token != null && response.data!.token.isNotEmpty) {
        final tokenResult = await _tokenStorageService.writeAccessToken(
          response.data!.token,
        );
        if (tokenResult is ApiFailure) {
          throw tokenResult.error;
        }
      }
      return response.data!.toEntity(message: response.message);
    });
  }
}
