import 'package:dio/dio.dart';

import 'package:frontend/core/constants/app_constants.dart';
import 'package:frontend/core/di/service_locator.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/core/storage/token_storage_service.dart';

// Configure the shared HTTP client used by generated Retrofit services.
class DioClient {
  late final Dio dio;
  final TokenStorageService _tokenStorageService = getIt
      .get<TokenStorageService>();

  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: AppConstant.baseUrl,
        connectTimeout: Duration(seconds: 30),
        receiveTimeout: Duration(seconds: 30),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      ),
    );
    // Add the current bearer token to authenticated requests when one is available.
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final response = await _tokenStorageService.getAccessToken();
          response.when(
            success: (token) {
              if (token != null && token.isNotEmpty) {
                options.headers['Authorization'] = 'Bearer $token';
              }
              return handler.next(options);
            },
            failure: (error) {
              handler.reject(
                DioException(requestOptions: options, error: error),
              );
            },
          );
        },
        onError: (error, handler) {
          // Preserve Dio's original exception for the repository safe-call boundary.
          handler.next(error);
        },
      ),
    );
  }
}
