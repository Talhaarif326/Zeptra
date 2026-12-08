import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/core/network/api_safe_call.dart';
import 'package:frontend/core/storage/token_storage_sevice.dart';
import 'package:frontend/features/auth/data/datasource/auth_api_services.dart';
import 'package:frontend/features/auth/data/mapper/login_mapper.dart';
import 'package:frontend/features/auth/data/mapper/reset_password_mapper.dart';
import 'package:frontend/features/auth/data/mapper/signup_mapper.dart';
import 'package:frontend/features/auth/data/model/forgot_password_request_model/forgot_password_request_model.dart';
import 'package:frontend/features/auth/data/model/login_request_model/login_request_model.dart';
import 'package:frontend/features/auth/data/model/reset_password_request_model/reset_password_request_model.dart';
import 'package:frontend/features/auth/data/model/signup_request_model/signup_request_model.dart';
import 'package:frontend/features/auth/domain/entity/login_entity.dart';
import 'package:frontend/features/auth/domain/entity/reset_password_entity.dart';
import 'package:frontend/features/auth/domain/entity/signup_entity.dart';
import 'package:frontend/features/auth/domain/repository/auth_repository.dart';
import 'package:frontend/features/auth/domain/usercases/auth_request_model.dart';

// Translate domain inputs into API requests and persist tokens before reporting success.
class AuthRepositoryImpl extends AuthRepository {
  final AuthApiServices apiServices;
  final TokenStorageService _tokenStorageService;

  AuthRepositoryImpl({
    required this.apiServices,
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
      final response = await apiServices.signup(requestModel);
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
      final response = await apiServices.login(requestModel);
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
      final response = await apiServices.forgotPassword(requestModel);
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
      final response = await apiServices.resetPassword(token, requestModel);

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
