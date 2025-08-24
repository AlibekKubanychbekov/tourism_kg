import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/error/failure.dart';

abstract class AuthRepository {
  Future<Either<Failure, void>> register({
    required String email,
    required String login,
    required String password,
  });

  Future<Either<Failure, void>> login({
    required String email,
    required String password,
  });
  Future<Either<Failure, void>> loginWithTelegram({
    required String phoneNumber,
    required String otp,
  });

  Future<Either<Failure, String>> getTelegramAuthUrl();

  Future<Either<Failure, void>> requestTelegramOtp({
    required String phoneNumber,
  });

  Future<Either<Failure, void>> verifyOtp({required String otp});

  Future<Either<Failure, String>> refreshToken();

  Future<Either<Failure, String>> getOtpEmail();

  Future<Either<Failure, void>> forgotPassword({required String email});

  Future<Either<Failure, void>> logout();
}
