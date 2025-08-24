import 'package:get_it/get_it.dart';
import 'package:tourism_kg/core/base/base_di.dart';
import 'package:tourism_kg/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:tourism_kg/features/auth/data/datasources/auth_remote_data_source_impl.dart';
import 'package:tourism_kg/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:tourism_kg/features/auth/domain/repositories/auth_repository.dart';
import 'package:tourism_kg/features/auth/domain/usecase/forgot_password_usecase.dart';
import 'package:tourism_kg/features/auth/domain/usecase/get_otp_email_usecase.dart';
import 'package:tourism_kg/features/auth/domain/usecase/get_telegram_auth_url_usecase.dart';
import 'package:tourism_kg/features/auth/domain/usecase/login_usecase.dart';
import 'package:tourism_kg/features/auth/domain/usecase/login_with_telegram_usecase.dart';
import 'package:tourism_kg/features/auth/domain/usecase/logout_usecase.dart';
import 'package:tourism_kg/features/auth/domain/usecase/refresh_token_usecase.dart';
import 'package:tourism_kg/features/auth/domain/usecase/register_usecase.dart';
import 'package:tourism_kg/features/auth/domain/usecase/request_telegram_otp_usecase.dart';
import 'package:tourism_kg/features/auth/domain/usecase/verify_otp_usecase.dart';
import 'package:tourism_kg/features/auth/presentation/bloc/auth_bloc.dart';

class AuthDi extends BaseDi {
  @override
  void setup(GetIt di) {
    di
      ..registerFactory(
        () => AuthBloc(
          loginUseCase: di(),
          registerUseCase: di(),
          logoutUseCase: di(),
          verifyOtpUseCase: di(),
          getOtpEmailUseCase: di(),
          getTelegramAuthUrlUseCase: di(),
          loginWithTelegramUseCase: di(),
          requestTelegramOtpUseCase: di(),
          forgotPasswordUseCase: di(),
        ),
      )
      ..registerFactory(() => ForgotPasswordUseCase(di()))
      ..registerFactory(() => LoginUseCase(repository: di()))
      ..registerFactory(() => RegisterUseCase(repository: di()))
      ..registerFactory(() => LogoutUseCase(repository: di()))
      ..registerFactory(() => VerifyOtpUseCase(repository: di()))
      ..registerFactory(() => GetOtpEmailUseCase(repository: di()))
      ..registerFactory(() => GetTelegramAuthUrlUseCase(repository: di()))
      ..registerFactory(() => LoginWithTelegramUseCase(repository: di()))
      ..registerFactory(() => RequestTelegramOtpUseCase(repository: di()))
      ..registerFactory(() => RefreshTokenUseCase(repository: di()))
      ..registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(remoteDataSource: di()),
      )
      ..registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSourceImpl(dio: di(), secureStorage: di()),
      );
  }
}
