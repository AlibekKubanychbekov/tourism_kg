import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/auth/domain/repositories/auth_repository.dart';

class VerifyOtpUseCase implements BaseUseCase<void, VerifyOtpParams> {
  VerifyOtpUseCase({required AuthRepository repository})
    : _repository = repository;
  final AuthRepository _repository;

  @override
  Future<Either<Failure, void>> call(VerifyOtpParams params) async {
    return _repository.verifyOtp(otp: params.otp);
  }
}

class VerifyOtpParams extends Equatable {
  const VerifyOtpParams({required this.otp});
  final String otp;

  @override
  List<Object> get props => [otp];
}
