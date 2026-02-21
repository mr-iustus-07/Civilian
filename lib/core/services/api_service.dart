import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/api_endpoints.dart';
import '../utils/logger.dart';
import '../../features/auth/provider/auth_provider.dart';

class ApiService {
  final Dio _dio;

  ApiService._(this._dio);

  /*
  |--------------------------------------------------------------------------
  | FACTORY INITIALIZER
  |--------------------------------------------------------------------------
  */

  factory ApiService(Ref ref) {
    final options = BaseOptions(
      baseUrl: ApiEndpoints.versionedBase,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 10),
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
    );

    final dio = Dio(options);

    dio.interceptors.addAll([
      _AuthInterceptor(ref),
      _LoggingInterceptor(),
      _ErrorInterceptor(),
    ]);

    return ApiService._(dio);
  }

  Dio get client => _dio;
}

/*
|--------------------------------------------------------------------------
| AUTH TOKEN INTERCEPTOR
|--------------------------------------------------------------------------
*/

class _AuthInterceptor extends Interceptor {
  final Ref ref;

  _AuthInterceptor(this.ref);

  @override
  void onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) {
    final authState = ref.read(authProvider);

    if (authState.accessToken != null) {
      options.headers["Authorization"] =
          "Bearer ${authState.accessToken}";
    }

    handler.next(options);
  }
}

/*
|--------------------------------------------------------------------------
| LOGGING INTERCEPTOR
|--------------------------------------------------------------------------
*/

class _LoggingInterceptor extends Interceptor {
  @override
  void onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) {
    CivilianLogger.debug(
      "➡️ ${options.method} ${options.uri}",
      tag: "API_REQUEST",
    );
    handler.next(options);
  }

  @override
  void onResponse(
      Response response,
      ResponseInterceptorHandler handler,
      ) {
    CivilianLogger.info(
      "✅ ${response.statusCode} ${response.requestOptions.uri}",
      tag: "API_RESPONSE",
    );
    handler.next(response);
  }

  @override
  void onError(
      DioException err,
      ErrorInterceptorHandler handler,
      ) {
    CivilianLogger.error(
      "❌ ${err.response?.statusCode} ${err.requestOptions.uri}",
      tag: "API_ERROR",
      error: err,
      stackTrace: err.stackTrace,
    );
    handler.next(err);
  }
}

/*
|--------------------------------------------------------------------------
| ERROR NORMALIZATION INTERCEPTOR
|--------------------------------------------------------------------------
*/

class _ErrorInterceptor extends Interceptor {
  @override
  void onError(
      DioException err,
      ErrorInterceptorHandler handler,
      ) {
    String message = "Unexpected error occurred.";

    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout) {
      message = "Connection timeout. Please try again.";
    } else if (err.response != null) {
      message = err.response?.data["message"] ??
          "Server error occurred.";
    } else if (err.type == DioExceptionType.connectionError) {
      message = "No internet connection.";
    }

    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        error: message,
      ),
    );
  }
}

/*
|--------------------------------------------------------------------------
| RIVERPOD PROVIDER
|--------------------------------------------------------------------------
*/

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService(ref);
});