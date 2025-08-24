import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/core/mixin/repository_error_handler.dart';
import 'package:tourism_kg/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:tourism_kg/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl with RepositoryErrorHandler implements AuthRepository {
  AuthRepositoryImpl({required this.remoteDataSource});
  final AuthRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, void>> register({
    required String email,
    required String login,
    required String password,
  }) async {
    return handleRequest<void>(
      () => remoteDataSource.registerWithEmail(
        email: email,
        login: login,
        password: password,
      ),
    );
  }

  @override
  Future<Either<Failure, void>> login({
    required String email,
    required String password,
  }) async {
    return handleRequest<void>(
      () => remoteDataSource.loginWithEmail(email: email, password: password),
    );
  }

  @override
  Future<Either<Failure, String>> getTelegramAuthUrl() async {
    return handleRequest<String>(remoteDataSource.getTelegramAuthUrl);
  }

  @override
  Future<Either<Failure, void>> requestTelegramOtp({
    required String phoneNumber,
  }) {
    return handleRequest<void>(
      () => remoteDataSource.requestTelegramOtp(phoneNumber: phoneNumber),
    );
  }

  @override
  Future<Either<Failure, void>> loginWithTelegram({
    required String phoneNumber,
    required String otp,
  }) async {
    return handleRequest<void>(
      () => remoteDataSource.loginWithTelegram(
        phoneNumber: phoneNumber,
        otp: otp,
      ),
    );
  }

  @override
  Future<Either<Failure, String>> getOtpEmail() async {
    return handleRequest<String>(remoteDataSource.getOtpEmail);
  }

  @override
  Future<Either<Failure, void>> verifyOtp({required String otp}) async {
    return handleRequest<void>(() => remoteDataSource.verifyOtp(otp: otp));
  }

  @override
  Future<Either<Failure, void>> forgotPassword({required String email}) {
    return handleRequest<void>(
      () => remoteDataSource.forgotPassword(email: email),
    );
  }

  @override
  Future<Either<Failure, String>> refreshToken() async {
    return handleRequest<String>(remoteDataSource.refreshToken);
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await remoteDataSource.logout();
      return const Right(null);
    } catch (e) {
      return const Left(CacheFailure('Не удалось выйти из аккаунта'));
    }
  }
}
