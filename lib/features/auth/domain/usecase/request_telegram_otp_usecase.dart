import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/auth/domain/repositories/auth_repository.dart';

class RequestTelegramOtpUseCase
    implements BaseUseCase<void, RequestTelegramOtpParams> {
  RequestTelegramOtpUseCase({required AuthRepository repository})
    : _repository = repository;
  final AuthRepository _repository;

  @override
  Future<Either<Failure, void>> call(RequestTelegramOtpParams params) {
    return _repository.requestTelegramOtp(phoneNumber: params.phoneNumber);
  }
}

class RequestTelegramOtpParams extends Equatable {
  const RequestTelegramOtpParams({required this.phoneNumber});
  final String phoneNumber;

  @override
  List<Object> get props => [phoneNumber];
}
