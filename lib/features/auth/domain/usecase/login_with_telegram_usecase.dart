import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/auth/domain/repositories/auth_repository.dart';

class LoginWithTelegramUseCase
    implements BaseUseCase<void, LoginWithTelegramParams> {
  LoginWithTelegramUseCase({required AuthRepository repository})
    : _repository = repository;
  final AuthRepository _repository;

  @override
  Future<Either<Failure, void>> call(LoginWithTelegramParams params) {
    return _repository.loginWithTelegram(
      phoneNumber: params.phoneNumber,
      otp: params.otp,
    );
  }
}

class LoginWithTelegramParams extends Equatable {
  const LoginWithTelegramParams({required this.phoneNumber, required this.otp});
  final String phoneNumber;
  final String otp;

  @override
  List<Object> get props => [phoneNumber, otp];
}
