import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/profile/data/repositories/profile_repository_impl.dart'; // Для ValidationFailure

mixin RepositoryErrorHandler {
  Future<Either<Failure, T>> handleRequest<T>(Future<T> Function() call) async {
    try {
      final result = await call();
      return Right(result);
    } on DioException catch (e) {
      if (e.response?.statusCode == 400 && e.response?.data is Map) {
        final errors = (e.response!.data as Map).map(
          (key, value) => MapEntry(
            key.toString(),
            (value as List).map((e) => e.toString()).toList(),
          ),
        );
        return Left(ValidationFailure(errors));
      }
      var errorMessage = 'Произошла неизвестная ошибка.';
      final responseData = e.response?.data;
      if (responseData is Map<String, dynamic>) {
        final data = responseData;
        if (data.containsKey('detail')) {
          errorMessage = data['detail'].toString();
        } else if (data.containsKey('error')) {
          errorMessage = data['error'].toString();
        } else if (data.values.isNotEmpty && data.values.first is List) {
          errorMessage = (data.values.first as List).first.toString();
        }
      } else if (responseData is String && responseData.isNotEmpty) {
        errorMessage = responseData;
      } else if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        errorMessage = 'Сервер не отвечает. Попробуйте позже.';
      } else if (e.type == DioExceptionType.unknown) {
        errorMessage = 'Ошибка соединения. Проверьте ваш интернет.';
      }
      return Left(ServerFailure(errorMessage));
    } catch (e) {
      return Left(ServerFailure('Произошла непредвиденная ошибка: $e'));
    }
  }
}
