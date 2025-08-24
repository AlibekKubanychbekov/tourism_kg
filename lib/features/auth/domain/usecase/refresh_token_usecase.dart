import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/auth/domain/repositories/auth_repository.dart';

class RefreshTokenUseCase implements BaseUseCase<String, NoParams> {
  RefreshTokenUseCase({required AuthRepository repository})
    : _repository = repository;
  final AuthRepository _repository;

  @override
  Future<Either<Failure, String>> call(NoParams params) async {
    return _repository.refreshToken();
  }
}
