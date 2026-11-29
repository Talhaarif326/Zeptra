import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:frontend/core/constants/app_constants.dart';

// Configure the shared HTTP client used by generated Retrofit services.
class DioClient {
  late final Dio dio;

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
          final String jwtToken = dotenv.env['JWT_TOKEN'] ?? '';
          if (jwtToken.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $jwtToken';
          }
          return handler.next(options);
        },
        onError: (error, handler) {
          // Preserve Dio's original exception for the repository safe-call boundary.
          handler.next(error);
        },
      ),
    );
  }
}
