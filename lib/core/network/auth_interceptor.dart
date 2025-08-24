import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:tourism_kg/core/service/service_locator.dart'; // DI контейнер

class AuthInterceptor extends Interceptor {
  AuthInterceptor(this.dio);
  final Dio dio;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!options.path.contains('/api/token/') &&
        !options.path.contains('/user/')) {
      final token = await di<FlutterSecureStorage>().read(key: 'access_token');
      if (token != null) {
        options.headers['authorization'] = 'Bearer $token';
      }
    }
    return super.onRequest(options, handler);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      if (err.requestOptions.path.contains('/api/token/refresh/')) {
        return super.onError(err, handler);
      }

      try {
        final refreshTokenResponse =
            await Dio(BaseOptions(baseUrl: dio.options.baseUrl)).post<dynamic>(
              '/api/token/refresh/',
              data: {
                'refresh': await di<FlutterSecureStorage>().read(
                  key: 'refresh_token',
                ),
              },
            );

        if (refreshTokenResponse.statusCode == 200) {
          final newAccessToken =
              (refreshTokenResponse.data as Map<String, dynamic>)['access'];
          await di<FlutterSecureStorage>().write(
            key: 'access_token',
            value: newAccessToken as String?,
          );
          err.requestOptions.headers['Authorization'] =
              'Bearer $newAccessToken';

          final response = await dio.fetch<dynamic>(err.requestOptions);
          return handler.resolve(response);
        }
      } on DioException {
        return super.onError(err, handler);
      }
    }
    return super.onError(err, handler);
  }
}
