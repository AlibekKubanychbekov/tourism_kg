import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:tourism_kg/features/auth/data/datasources/auth_remote_data_source.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl({required this.dio, required this.secureStorage});
  final Dio dio;
  final FlutterSecureStorage secureStorage;

  @override
  Future<void> registerWithEmail({
    required String email,
    required String login,
    required String password,
  }) async {
    await dio.post<Map<String, dynamic>>(
      '/user/register-with-email/',
      data: {'email': email, 'login': login, 'password': password},
    );
  }

  @override
  Future<void> loginWithEmail({
    required String password,
    required String email,
  }) async {
    final response = await dio.post<Map<String, dynamic>>(
      '/user/auth-with-email/',
      data: {'identifier': email, 'password': password},
    );

    if (response.data != null) {
      await secureStorage.write(
        key: 'access_token',
        value: response.data!['access'] as String,
      );
      await secureStorage.write(
        key: 'refresh_token',
        value: response.data!['refresh'] as String,
      );
    }
  }

  @override
  Future<void> loginWithTelegram({
    required String phoneNumber,
    required String otp,
  }) async {
    final response = await dio.post<dynamic>(
      '/user/auth-with-tg/',
      data: {'phone_number': phoneNumber, 'otp': otp},
    );
    if (response.data is Map<String, dynamic>) {
      final data = response.data as Map<String, dynamic>;
      await secureStorage.write(
        key: 'access_token',
        value: data['access'] as String,
      );
      await secureStorage.write(
        key: 'refresh_token',
        value: data['refresh'] as String,
      );
    } else if (response.data is String) {
      throw Exception(response.data);
    } else {
      throw Exception('Неожиданный формат ответа от сервера.');
    }
  }

  @override
  Future<String> getTelegramAuthUrl() async {
    final response = await dio.get<Map<String, dynamic>>('/user/auth-with-tg/');
    return response.data!['chat_url'] as String;
  }

  @override
  Future<void> verifyOtp({required String otp}) async {
    final response = await dio.post<Map<String, dynamic>>(
      '/user/otp-verify/',
      data: {'otp': otp},
    );
    if (response.data != null) {
      await secureStorage.write(
        key: 'access_token',
        value: response.data!['access'] as String,
      );
      await secureStorage.write(
        key: 'refresh_token',
        value: response.data!['refresh'] as String,
      );
    } else {
      throw Exception('Сервер не вернул токены после проверки OTP.');
    }
  }

  @override
  Future<void> forgotPassword({required String email}) async {
    await dio.post<Map<String, dynamic>>(
      '/user/forgot-password/',
      data: {'email': email},
    );
  }

  @override
  Future<String> getOtpEmail() async {
    final response = await dio.get<Map<String, dynamic>>('/user/otp-verify/');
    final responseData = response.data;

    if (responseData != null && responseData['email'] is String) {
      return responseData['email'] as String;
    }
    throw Exception('Invalid response format from getOtpEmail');
  }

  @override
  Future<void> requestTelegramOtp({required String phoneNumber}) async {
    await dio.get<Map<String, dynamic>>(
      '/user/auth-with-tg/',
      data: {'phone_number': phoneNumber},
    );
  }

  @override
  Future<String> refreshToken() async {
    final refreshToken = await secureStorage.read(key: 'refresh_token');
    if (refreshToken == null) throw Exception('No refresh token found');

    final response = await dio.post<Map<String, dynamic>>(
      '/user/token/refresh/',
      data: {'refresh': refreshToken},
    );

    final newAccessToken = response.data!['access'] as String;
    await secureStorage.write(key: 'access_token', value: newAccessToken);
    return newAccessToken;
  }

  @override
  Future<void> logout() async {
    final refreshToken = await secureStorage.read(key: 'refresh_token');
    if (refreshToken == null) {
      await secureStorage.deleteAll();
      return;
    }

    try {
      await dio.post<Map<String, dynamic>>(
        '/user/logout/',
        data: {'refresh': refreshToken},
      );
    } finally {
      await secureStorage.deleteAll();
    }
  }
}
